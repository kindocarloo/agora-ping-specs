-- ============================================================================
-- agora-ping — Forward Migration v1.0.2 (Supabase PostgreSQL)
-- ============================================================================
-- Applied on top of: agora-ping-specs/design/db-schema/v1.0.1.sql
-- Baseline specs   : agora-ping-specs/analysis/business-logic-v1.1.md
--                    agora-ping-specs/analysis/business-requirements.md (UR9 / FR 9.1)
--                    agora-ping-specs/analysis/use-case-model.md (Use Case J / n)
-- Design guide     : agora-ping-specs/design/db-design-choices.md
-- Versioning       : Patch bump (v1.0.1 -> v1.0.2) — additive, idempotent
--                    forward migration; never edits applied v1.0.0.sql or v1.0.1.sql.
--
-- Scope addressed:
--   Closes the schema coverage gap for UR9 / FR 9.1 ("Institutional Workspace
--   and Subscription Management") and Use Case J / n ("Manage workspaces and
--   subscriptions") by adding:
--     1. Closed-vocabulary enums for organization types, onboarding lifecycle,
--        institutional subscription tiers, and subscription statuses.
--     2. `public.institutional_workspace` for research organization workspaces
--        and partner station onboarding setup records.
--     3. `public.workspace_subscription` for institutional SaaS subscription
--        lifecycle tracking (enforcing valid dates, live parent workspace checks,
--        and at most one concurrent active/trial/past_due subscription).
--     4. Deny-by-default RLS and PostgREST privilege revocation from PUBLIC,
--        `anon`, and `authenticated` (strictly Admin / System Admin via API).
-- ============================================================================

BEGIN;

-- ============================================================================
-- 1. ENUM TYPES (Idempotent closed vocabularies; db-design-choices.md §7)
-- ============================================================================

DO $$ BEGIN
  CREATE TYPE public.organization_type AS ENUM (
    'suc',
    'da_station',
    'lgu',
    'research_institute',
    'cooperative',
    'other'
  );
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

DO $$ BEGIN
  CREATE TYPE public.onboarding_status AS ENUM (
    'pending',
    'in_progress',
    'completed',
    'paused'
  );
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

DO $$ BEGIN
  CREATE TYPE public.subscription_tier AS ENUM (
    'pilot',
    'regional',
    'national',
    'custom'
  );
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

DO $$ BEGIN
  CREATE TYPE public.subscription_status AS ENUM (
    'trial',
    'active',
    'past_due',
    'suspended',
    'cancelled'
  );
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

-- ============================================================================
-- 2. TABLES: INSTITUTIONAL WORKSPACES & SUBSCRIPTIONS (UR9 / FR 9.1)
-- ============================================================================

-- Institutional research workspaces and partner station onboarding records.
-- Managed exclusively by A. System Administrator and B. Administrator via API.
CREATE TABLE IF NOT EXISTS public.institutional_workspace (
  id                bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid              uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
  organization_name text NOT NULL,
  organization_type public.organization_type NOT NULL DEFAULT 'suc',
  station_name      text,
  zone_uuid         uuid,
  onboarding_status public.onboarding_status NOT NULL DEFAULT 'pending',
  setup_date        date,
  is_active         boolean NOT NULL DEFAULT true,
  notes             text,
  created_by        uuid,
  created_at        timestamptz NOT NULL DEFAULT now(),
  updated_at        timestamptz NOT NULL DEFAULT now(),
  archived_at       timestamptz,
  CONSTRAINT institutional_workspace_pkey PRIMARY KEY (id),
  CONSTRAINT chk_institutional_workspace_org_nonempty
    CHECK (btrim(organization_name) <> '')
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_institutional_workspace_org_station_live
  ON public.institutional_workspace (
    lower(btrim(organization_name)),
    lower(btrim(COALESCE(station_name, '')))
  )
  WHERE archived_at IS NULL;

CREATE INDEX IF NOT EXISTS idx_institutional_workspace_zone_live
  ON public.institutional_workspace (zone_uuid)
  WHERE archived_at IS NULL AND zone_uuid IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_institutional_workspace_onboarding_live
  ON public.institutional_workspace (onboarding_status, is_active)
  WHERE archived_at IS NULL;

-- Subscription lifecycle records for institutional research workspaces.
-- Uses `workspace_uuid` (uuid-native per db-design-choices.md §3) with
-- trigger-enforced live-workspace verification and `FOR SHARE` locking.
CREATE TABLE IF NOT EXISTS public.workspace_subscription (
  id             bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid           uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
  workspace_uuid uuid NOT NULL,
  plan_tier      public.subscription_tier NOT NULL DEFAULT 'pilot',
  status         public.subscription_status NOT NULL DEFAULT 'trial',
  start_date     date NOT NULL DEFAULT CURRENT_DATE,
  renewal_date   date,
  notes          text,
  created_by     uuid,
  created_at     timestamptz NOT NULL DEFAULT now(),
  updated_at     timestamptz NOT NULL DEFAULT now(),
  archived_at    timestamptz,
  CONSTRAINT workspace_subscription_pkey PRIMARY KEY (id),
  CONSTRAINT chk_workspace_subscription_dates
    CHECK (renewal_date IS NULL OR renewal_date >= start_date)
);

-- At most one live open subscription (`trial`, `active`, or `past_due`) per workspace.
CREATE UNIQUE INDEX IF NOT EXISTS idx_workspace_subscription_open_live
  ON public.workspace_subscription (workspace_uuid)
  WHERE archived_at IS NULL AND status IN ('trial', 'active', 'past_due');

CREATE INDEX IF NOT EXISTS idx_workspace_subscription_workspace_live
  ON public.workspace_subscription (workspace_uuid, start_date DESC)
  WHERE archived_at IS NULL;

CREATE INDEX IF NOT EXISTS idx_workspace_subscription_status_renewal
  ON public.workspace_subscription (status, renewal_date)
  WHERE archived_at IS NULL;

-- ============================================================================
-- 3. INTEGRITY TRIGGERS (Immutable Attribution & Live Workspace Verification)
-- ============================================================================

CREATE OR REPLACE FUNCTION public.enforce_institutional_workspace_integrity()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF TG_OP = 'UPDATE' AND OLD.created_by IS NOT NULL
     AND NEW.created_by IS DISTINCT FROM OLD.created_by THEN
    RAISE EXCEPTION 'institutional_workspace.created_by is immutable once stamped (uuid=%).', OLD.uuid
      USING ERRCODE = 'check_violation';
  END IF;

  IF NEW.zone_uuid IS NOT NULL THEN
    IF NOT EXISTS (
      SELECT 1
      FROM   public.zone z
      WHERE  z.uuid = NEW.zone_uuid
        AND  z.archived_at IS NULL
    ) THEN
      RAISE EXCEPTION 'institutional_workspace.zone_uuid (%) must reference an active coarse zone.', NEW.zone_uuid
        USING ERRCODE = 'foreign_key_violation';
    END IF;
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_institutional_workspace_integrity ON public.institutional_workspace;
CREATE TRIGGER trg_institutional_workspace_integrity
  BEFORE INSERT OR UPDATE ON public.institutional_workspace
  FOR EACH ROW EXECUTE FUNCTION public.enforce_institutional_workspace_integrity();

CREATE OR REPLACE FUNCTION public.enforce_workspace_subscription_integrity()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
  v_workspace_live boolean;
BEGIN
  IF TG_OP = 'UPDATE' AND OLD.created_by IS NOT NULL
     AND NEW.created_by IS DISTINCT FROM OLD.created_by THEN
    RAISE EXCEPTION 'workspace_subscription.created_by is immutable once stamped (uuid=%).', OLD.uuid
      USING ERRCODE = 'check_violation';
  END IF;

  IF TG_OP = 'UPDATE' AND NEW.workspace_uuid IS DISTINCT FROM OLD.workspace_uuid THEN
    RAISE EXCEPTION 'workspace_subscription.workspace_uuid cannot be reparented (uuid=%).', OLD.uuid
      USING ERRCODE = 'check_violation';
  END IF;

  SELECT (w.archived_at IS NULL)
    INTO v_workspace_live
  FROM   public.institutional_workspace w
  WHERE  w.uuid = NEW.workspace_uuid
  FOR SHARE;

  IF NOT FOUND OR NOT v_workspace_live THEN
    RAISE EXCEPTION 'workspace_subscription.workspace_uuid (%) must reference a live institutional_workspace.', NEW.workspace_uuid
      USING ERRCODE = 'foreign_key_violation';
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_workspace_subscription_integrity ON public.workspace_subscription;
CREATE TRIGGER trg_workspace_subscription_integrity
  BEFORE INSERT OR UPDATE ON public.workspace_subscription
  FOR EACH ROW EXECUTE FUNCTION public.enforce_workspace_subscription_integrity();

-- ============================================================================
-- 4. RLS ENABLEMENT & POSTGREST GRANT LOCKDOWN (Admin-Only Tables)
-- ============================================================================
-- Institutional workspaces and subscriptions are never publicly exposed;
-- `agora-ping-api` accesses them via `service_role` after verifying Role A/B.

ALTER TABLE public.institutional_workspace ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.workspace_subscription  ENABLE ROW LEVEL SECURITY;

DO $$
DECLARE
  v_role  text;
  v_table text;
BEGIN
  FOREACH v_table IN ARRAY ARRAY[
    'institutional_workspace',
    'workspace_subscription'
  ] LOOP
    EXECUTE format('REVOKE ALL ON TABLE public.%I FROM PUBLIC', v_table);
  END LOOP;

  FOREACH v_role IN ARRAY ARRAY['anon', 'authenticated'] LOOP
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = v_role) THEN
      FOREACH v_table IN ARRAY ARRAY[
        'institutional_workspace',
        'workspace_subscription'
      ] LOOP
        EXECUTE format('REVOKE ALL ON TABLE public.%I FROM %I', v_table, v_role);
      END LOOP;
    END IF;
  END LOOP;
END $$;

COMMIT;
