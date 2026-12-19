-- ============================================================================
-- agora-ping — Verification Test Suite for Forward Migration v1.0.2
-- ============================================================================
-- Prerequisites : Apply v1.0.0.sql, v1.0.1.sql, and v1.0.2.sql in order.
-- Execution     : Runs inside a single transaction and rolls back all fixtures.
--                 psql -v ON_ERROR_STOP=1 -f v1.0.2.test.sql
-- Status        : Statically authored; requires live PostgreSQL execution.
-- ============================================================================

BEGIN;

DO $$
DECLARE
  v_admin_uuid     uuid := gen_random_uuid();
  v_other_uuid     uuid := gen_random_uuid();
  v_zone_uuid      uuid := gen_random_uuid();
  v_ws_uuid        uuid := gen_random_uuid();
  v_sub_uuid       uuid := gen_random_uuid();
  v_sub2_uuid      uuid := gen_random_uuid();
  v_caught         boolean;
  v_rls_ws         boolean;
  v_rls_sub        boolean;
BEGIN
  -- 1. Seed active coarse zone fixture.
  INSERT INTO public.zone (uuid, code, name, region_name, zone_level, created_by)
  VALUES (v_zone_uuid, 'PH-08-BAYBAY-TEST', 'Baybay City (Test)', 'Eastern Visayas', 'municipality', v_admin_uuid);

  -- 2. Valid workspace creation succeeds.
  INSERT INTO public.institutional_workspace (
    uuid, organization_name, organization_type, station_name,
    zone_uuid, onboarding_status, setup_date, is_active, created_by
  )
  VALUES (
    v_ws_uuid, 'Visayas State University', 'suc', 'PhilRootcrops Station',
    v_zone_uuid, 'in_progress', DATE '2026-10-01', true, v_admin_uuid
  );

  -- 3. Duplicate live (organization_name, station_name) case-insensitive is rejected.
  v_caught := false;
  BEGIN
    INSERT INTO public.institutional_workspace (
      organization_name, organization_type, station_name, created_by
    )
    VALUES ('visayas state university', 'suc', 'philrootcrops station', v_admin_uuid);
  EXCEPTION WHEN unique_violation THEN
    v_caught := true;
  END;
  ASSERT v_caught, 'Duplicate live institutional workspace must be rejected.';

  -- 4. Immutable created_by on institutional_workspace is enforced.
  v_caught := false;
  BEGIN
    UPDATE public.institutional_workspace
    SET    created_by = v_other_uuid
    WHERE  uuid = v_ws_uuid;
  EXCEPTION WHEN check_violation THEN
    v_caught := true;
  END;
  ASSERT v_caught, 'institutional_workspace.created_by must be immutable.';

  -- 5. Valid subscription succeeds.
  INSERT INTO public.workspace_subscription (
    uuid, workspace_uuid, plan_tier, status, start_date, renewal_date, created_by
  )
  VALUES (
    v_sub_uuid, v_ws_uuid, 'pilot', 'active', DATE '2026-10-01', DATE '2027-10-01', v_admin_uuid
  );

  -- 6. Second concurrent open subscription on same workspace is rejected.
  v_caught := false;
  BEGIN
    INSERT INTO public.workspace_subscription (
      uuid, workspace_uuid, plan_tier, status, start_date, created_by
    )
    VALUES (v_sub2_uuid, v_ws_uuid, 'regional', 'trial', DATE '2026-11-01', v_admin_uuid);
  EXCEPTION WHEN unique_violation THEN
    v_caught := true;
  END;
  ASSERT v_caught, 'Workspace must allow at most one live open subscription.';

  -- 7. Invalid date order (renewal_date < start_date) is rejected.
  v_caught := false;
  BEGIN
    INSERT INTO public.workspace_subscription (
      workspace_uuid, plan_tier, status, start_date, renewal_date, created_by
    )
    VALUES (v_ws_uuid, 'pilot', 'cancelled', DATE '2026-10-15', DATE '2026-10-01', v_admin_uuid);
  EXCEPTION WHEN check_violation THEN
    v_caught := true;
  END;
  ASSERT v_caught, 'renewal_date earlier than start_date must be rejected.';

  -- 8. Subscription referencing non-existent workspace is rejected.
  v_caught := false;
  BEGIN
    INSERT INTO public.workspace_subscription (
      workspace_uuid, plan_tier, status, start_date, created_by
    )
    VALUES (gen_random_uuid(), 'pilot', 'trial', DATE '2026-10-01', v_admin_uuid);
  EXCEPTION WHEN foreign_key_violation THEN
    v_caught := true;
  END;
  ASSERT v_caught, 'Orphan workspace_subscription must be rejected.';

  -- 9. Reparenting workspace_uuid is rejected.
  v_caught := false;
  BEGIN
    UPDATE public.workspace_subscription
    SET    workspace_uuid = gen_random_uuid()
    WHERE  uuid = v_sub_uuid;
  EXCEPTION WHEN check_violation THEN
    v_caught := true;
  END;
  ASSERT v_caught, 'workspace_subscription.workspace_uuid must not be reparentable.';

  -- 10. Confirm RLS is enabled on both new admin tables.
  SELECT relrowsecurity INTO v_rls_ws  FROM pg_class WHERE relname = 'institutional_workspace' AND relnamespace = 'public'::regnamespace;
  SELECT relrowsecurity INTO v_rls_sub FROM pg_class WHERE relname = 'workspace_subscription'  AND relnamespace = 'public'::regnamespace;
  ASSERT v_rls_ws AND v_rls_sub, 'RLS must be enabled on institutional_workspace and workspace_subscription.';

  RAISE NOTICE 'ALL v1.0.2.sql VERIFICATION ASSERTIONS PASSED.';
END $$;

ROLLBACK;
