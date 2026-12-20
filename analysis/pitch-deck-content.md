# Agora Ping — Pitch Deck Content & Design Specification

- **Project Name:** Agora Ping (`agora-ping`, short code `AP`)
- **Team:** Apokbits *(Solo MVP founder: Gian Suico, BSCS, Visayas State University — Project Manager covering Lead Developer & Test Lead hats for MVP; dedicated post-pilot roles planned)*
- **Team Contact:** `24-1-00321@vsu.edu.ph`
- **Academic Period:** 2627S1 (`2026-08-10` to `2026-12-21`)
- **Scope:** Laboratory Exercise 3 — Steps 1a & 2 (content, baseline design, and visual standards)
- **Canva Editable Design (Custom Agritech, No Template):** https://www.canva.com/d/HRBWlTayxVikzU3 (`DAHePUfVM78`)
- **Exported Editable PPTX:** `agora-ping-specs/analysis/Pitch Deck.pptx`
- **Sample UI Mockups (Slide 3):** `agora-ping-specs/analysis/mockups/`

---

## 1. Visual Standards, Palette & Typography

### Recommended Font Pairing
- **Primary Font (Sans-Serif):** **Montserrat** (`Montserrat Bold`) — used consistently for slide titles, card/section headings, KPI callout numbers, and step badges.
- **Secondary Font (Sans-Serif):** **Open Sans** (`Open Sans`, `Open Sans Bold`) — used consistently for the cover tagline, body key points, labels, contact lines, stack pills, and source footnotes.

### Type Size Compliance Matrix (Verified Against Exported `.pptx` XML)

Canva exports its `1920 × 1080 px` presentation canvas to PowerPoint at `20 × 11.25 in` (`1 Canva px = 0.75 pt` in PowerPoint XML). Every text element in `Pitch Deck.pptx` was verified directly against the exported XML:

| Text Role | Lab 3 Requirement | Font Applied | Canva Size (px) | Exported PPTX Size (pt) | Status |
| --- | --- | --- | --- | --- | --- |
| **Title (Slide 1 & Slide Titles 2–7)** | 32–40 pt, bold | Montserrat Bold | 48–53 px | **36–39.75 pt bold** | Compliant |
| **Hero KPI Numbers & Step Badges** | Large key points (≤ 40 pt) | Montserrat Bold | 52–53 px | **39–39.75 pt bold** | Compliant |
| **Tagline (Slide 1)** | 18–24 pt | Open Sans | 32 px | **24 pt** | Compliant |
| **Headings (steps, cards, sections)** | 24–32 pt | Montserrat Bold | 32–36 px | **24–27 pt bold** | Compliant |
| **Body, Labels, Pills, Contact** | 18–24 pt (never smaller) | Open Sans / Montserrat Bold | 24–28 px | **18–21 pt** | Compliant |
| **Footnotes (citations)** | 10–12 pt | Open Sans | 16 px | **12 pt** | Compliant |

### Custom Agritech / Field-Science Palette (No Template)
- **Deep Forest Green (Hero Ground / Primary Ink):** `#16382C`
- **Botanical Green (Workflow / MVP Accent):** `#2D6A4F`
- **Botanical Sage (Positive Highlights / KPIs):** `#74C69D`
- **Warm Ivory Ground:** `#F8F6F0` (with crisp `#FFFFFF` content cards)
- **Warm Terracotta / Harvest Amber (Urgency / Post-MVP / SOM Accent):** `#D97736` / `#F5D9A0`

---

## 2. Slide-by-Slide Content, Typography, Speaker Notes & Traceability

---

### Slide 1 — Project Name, Tagline, and Team Contact

**Layout & Visuals:** Deep forest-green (`#16382C`) hero cover with organic concentric rings on the right, sage accent bar, and 4 rounded crop pills.

**On-Slide Text & Sizes (Exported PPTX):**
- **Contact Line (top-right):** `Contact: 24-1-00321@vsu.edu.ph` — *Open Sans, 18 pt*
- **Team Eyebrow:** `TEAM APOKBITS` — *Montserrat Bold, 18 pt*
- **Title:** `AGORA PING` — *Montserrat Bold, 39.75 pt*
- **Tagline:** `Root crop traits, captured offline. Labeled. Analysis-ready.` — *Open Sans, 24 pt*
- **Crop Pills:** `Cassava` · `Sweet Potato` · `Taro` · `Yam` — *Open Sans Bold, 18 pt*

**`[MISSING EVIDENCE]` Flags on Slide 1:** None *(verified contact email `24-1-00321@vsu.edu.ph` synced to `business-logic-v1.1.md`)*.

**Speaker Notes:**
> Welcome everyone. We are Team Apokbits, presenting Agora Ping — an offline-first Android and Web platform for root crop trait characterization and privacy-safe community data sharing, built for cassava, sweet potato, taro, and yam. Reach us at 24-1-00321@vsu.edu.ph.

**Supporting Repository Artifacts:**
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§1 Project Details: team `Apokbits`, team contact `24-1-00321@vsu.edu.ph`, code name `agora-ping`, short description, 4 crops)
- `agora-ping-specs/development/git-guidelines.md` (Part 2 Ecosystem-wide identity: Code Name `Agora Ping`, Short Code `AP`)

---

### Slide 2 — Problem

**Layout & Visuals:** Warm ivory ground (`#F8F6F0`) with a verified quantitative callout banner at top, a 2×2 grid of 4 white cards with matching icons and 12 pt APA footnotes, and a dark forest-green STEEPLE summary bar at bottom.

**On-Slide Text & Sizes (Exported PPTX):**
- **Title:** `Root crop data is still trapped on paper` — *Montserrat Bold, 36 pt*
- **Quantitative Callout Banner:** `Digital agri tools raise input adoption +22% & yields +4% (Fabregas et al., 2019) · PH cassava averages 6.06 t/ha (Onsay, 2021)` — *Open Sans Bold, 18 pt*
- **Card 1 Heading:** `Manual paper sheets cause coding errors & delays` — *Montserrat Bold, 24 pt*
  - **Card 1 Footnote:** `Source: Rife & Poland (2014); Fukuda et al. (2010); IPGRI (1999)` — *Open Sans, 12 pt*
- **Card 2 Heading:** `Specimen labels break across field, harvest & lab` — *Montserrat Bold, 24 pt*
  - **Card 2 Footnote:** `Source: Rife et al. (2022); Ferriol (2023)` — *Open Sans, 12 pt*
- **Card 3 Heading:** `Weak rural signal & digital gaps block online apps` — *Montserrat Bold, 24 pt*
  - **Card 3 Footnote:** `Source: Montesclaros & Teng (2023); Vizconde (2025); Aker et al. (2016)` — *Open Sans, 12 pt*
- **Card 4 Heading:** `Fragmented data speeds crop loss & erodes trust` — *Montserrat Bold, 24 pt*
  - **Card 4 Footnote:** `Source: Bélanger & Pilling (2019); Briones et al. (2023); Fraser (2019); RA 10173` — *Open Sans, 12 pt*
- **Bottom Summary Bar:** `35 verified sources · 7 STEEPLE factors · Urgent threats: cassava mosaic disease & coastal salinity` — *Open Sans Bold, 18 pt*

**`[MISSING EVIDENCE]` Flags on Slide 2:** None *(verified quantitative statistics from Fabregas et al. 2019 and Onsay 2021 synced directly into `planning/sense-making.md`)*.

**Speaker Notes:**
> Our 35-source STEEPLE environmental scan across 7 factors anchors both the urgency and the opportunity. Empirically, mobile agricultural advice increases recommended input adoption odds by 22% and crop yields by 4% (Fabregas, Kremer, & Schilbach, 2019), while Philippine cassava smallholders average just 6.06 t/ha with ~68% of production costs in labor and rentals, leaving thin margins near poverty thresholds (Onsay, 2021). Yet four bottlenecks trap root crop data today: (1) manual paper field sheets cause transcription errors and slow coding for R, Weka, and STAR (Rife & Poland, 2014; Fukuda et al., 2010; IPGRI, 1999); (2) physical plant labels fail across field, harvest, and laboratory stages (Rife et al., 2022; Ferriol, 2023); (3) weak rural broadband and uneven digital skills block online-only apps (Montesclaros & Teng, 2023; Vizconde, 2025; Aker et al., 2016); and (4) fragmented public databases accelerate genetic erosion while extractive platforms erode farmer trust and breach Data Privacy Act principles (Bélanger & Pilling, 2019; Briones et al., 2023; Fraser, 2019; RA 10173). Meanwhile, cassava mosaic disease and coastal salinity make resilient cultivar characterization urgent (Hareesh et al., 2023; Lloyd et al., 2021).

**Supporting Repository Artifacts:**
- `agora-ping-specs/planning/sense-making.md` (35 verified sources across 7 STEEPLE factors, including quantitative figures in Row 1 Fabregas et al. 2019 and Row 14 Onsay 2021)
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§1 Long Description: manual paper recording & R/Weka/STAR prep bottleneck)
- `agora-ping-specs/analysis/Manuscript Draft.docx` (§1.1, §1.2, §1.4 Problem Statement)

---

### Slide 3 — Solution

**Layout & Visuals:** Warm ivory ground (`#F8F6F0`) with a 4-step connected horizontal workflow (`1 → 2 → 3 → 4`), 3 framed **Sample UI Mockup** screenshots embedded on the bottom-left (`analysis/mockups/01–03.png`), and a deep forest-green KPI panel on the bottom-right.

**On-Slide Text & Sizes (Exported PPTX):**
- **Title:** `Agora Ping is the solution` — *Montserrat Bold, 36 pt*
- **Step 1:** `1` (*Montserrat Bold, 39 pt*) / `Characterize` (*Montserrat Bold, 24 pt*) / `Offline sequential wizard, no login — cuts coding errors` (*Open Sans, 18 pt*)
- **Step 2:** `2` (*Montserrat Bold, 39 pt*) / `Label` (*Montserrat Bold, 24 pt*) / `Zero-PII AP1 QR tags & PDFs — ends sample mix-ups` (*Open Sans, 18 pt*)
- **Step 3:** `3` (*Montserrat Bold, 39 pt*) / `Export` (*Montserrat Bold, 24 pt*) / `Auto-coded CSV/JSON + codebook for R, Weka & STAR` (*Open Sans, 18 pt*)
- **Step 4:** `4` (*Montserrat Bold, 39 pt*) / `Share & Govern` (*Montserrat Bold, 24 pt*) / `Opt-in sync, coarse zones, k ≥ 5 & private moderation` (*Open Sans, 18 pt*)
- **Embedded Sample UI Mockups (labeled `SAMPLE UI MOCKUP` inside each screen):**
  - `agora-ping-specs/analysis/mockups/01-android-trait-wizard.png` — Offline sequential trait wizard (`CAS · Cassava`, `Deck v1.0`, numeric codes, `Skip (NA)`)
  - `agora-ping-specs/analysis/mockups/02-offline-qr-label.png` — Offline `AP1` QR specimen label (real scannable zero-PII/zero-GPS QR + mud-safe fallback text + native share/print)
  - `agora-ping-specs/analysis/mockups/03-web-community-explorer.png` — Web community explorer (coarse polygons, `k ≥ 5` summary + `< 5` privacy suppression, private flag, zero public reputation scores)
- **KPI Panel (Right):**
  - `4` (*Montserrat Bold, 39.75 pt*) / `root crops (CAS · SWP · TAR · YAM)` (*Open Sans, 18 pt*)
  - `100%` (*Montserrat Bold, 39.75 pt*) / `offline field logging, QR & export` (*Open Sans, 18 pt*)
  - `0 PII` (*Montserrat Bold, 39.75 pt*) / `in QR tags · k ≥ 5 floor · Zero Financial Bait` (*Open Sans, 18 pt*)

**`[MISSING EVIDENCE]` Flags on Slide 3:** None *(live build screenshots remain pending code implementation; pre-code sample UI mockups are clearly labeled inside each frame and in speaker notes)*.

**Speaker Notes:**
> Agora Ping is THE solution because it delivers single-player value on Day 1 with zero internet dependency and zero mandatory login, while adding a privacy-safe community layer. Across our 8 MVP features (19 functional requirements, 10 top-level use cases A–J): (1) Characterize — a bundled v1.0 Official Guide Descriptor Engine (10–15 core descriptors per crop for Cassava, Sweet Potato, Taro, and Yam) powers a one-trait-per-screen sequential Android wizard with range validation, NA/null skip encoding for partial stages, and continuous multi-specimen field sessions. (2) Label — generates offline zero-PII AP1 QR specimen labels with human-readable fallback text, exported as single PNG/PDF or per-session printable PDF sheets via Android Native Share and Print Service, and scanned offline to update harvest or lab traits. (3) Export — automatically maps traits to official numeric research codes, escapes spreadsheet formula characters, and exports per-crop CSV/JSON files plus a matching deck-version codebook ready for R, Weka, or STAR. (4) Share & Govern — specimens stay local-only by default; explicit revocable opt-in sync generalizes exact plot coordinates into coarse zone polygons (discarding raw GPS), powers the Web/Android community explorer with an unbreakable k >= 5 regional aggregation floor, enforces private guideline-hit moderation (3 flags auto-hide, 3 confirmed hits trigger private hold, zero public reputation scores), and operates under a strict Zero Financial Bait policy. Note to presenter: the three screens shown are pre-code sample UI mockups illustrating the approved v1.1 MVP specifications — replace them with live build screenshots once implementation lands.

**Supporting Repository Artifacts:**
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§2 Positioning, §4 System Requirements MVP, §5 Privacy & Zero Financial Bait, §6 MVP Features, §7 Confirmed Governance Defaults)
- `agora-ping-specs/analysis/business-requirements.md` (User Requirements 1–9, 19 Functional Requirements)
- `agora-ping-specs/analysis/use-case-model.md` (Use Cases A–J, sub-use cases a–p, 7 Actors)
- `agora-ping-specs/design/db-schema/v1.0.0.sql` (Seeded crops `CAS`/`SWP`/`TAR`/`YAM` and governance constants `min_aggregation_k = 5`, `AP1`, `30d`/`7d` retention)

---

### Slide 4 — Market Opportunity

**Layout & Visuals:** Deep forest-green (`#16382C`) data slide with bottom-nested concentric TAM/SAM/SOM rings (terracotta SOM center), native sage bar chart of modeled institutional teams (`4 → 12 → 25`), target customer badges, and policy tailwind pills.

**On-Slide Text & Sizes (Exported PPTX):**
- **Title:** `Market opportunity` — *Montserrat Bold, 36 pt*
- **Concentric Market Graphic:**
  - Outer Ring (TAM): `TAM: PHP 55.59M/yr` / `1,853 PH institutions (CHED/DA/PSA)` — *Montserrat Bold, 18 pt*
  - Middle Ring (SAM): `SAM: PHP 6.33M/yr` / `211 SUCs, DA RFOs & Provinces` — *Montserrat Bold, 18 pt*
  - Inner Circle (SOM): `25 teams` / `11.8% of SAM` / `(Years 6–10)` — *Montserrat Bold, 21 pt*
- **SOM Headline:** `SOM: PHP 750K/yr SaaS · PHP 1.37M/yr total (Y6–10)` — *Montserrat Bold, 27 pt*
- **Native Bar Chart:** `Modeled institutional teams` — `Year 1–2: 4`, `Year 3–5: 12`, `Year 6–10: 25`
- **Target Customers:** `TARGET CUSTOMERS` (*Montserrat Bold, 18 pt*) — `SUCs`, `DA research stations`, `LGU agri teams` (*Open Sans, 18 pt*)
- **Policy Tailwind:** `POLICY TAILWIND` (*Montserrat Bold, 18 pt*) — `PD 1107 root crop mandate (VSU & BSU)`, `PDP 2023–2028 & RA 10173 privacy fit` (*Open Sans Bold, 18 pt*)

**`[MISSING EVIDENCE]` Flags on Slide 4:** None *(official bottom-up TAM/SAM/SOM calculation verified from CHED [113 SUCs], DA [16 RFOs], and PSA PSGC [82 provinces, 149 cities, 1,493 municipalities] at PHP 30,000/yr SaaS and coordinated into `planning/feasibility-analysis.md` and `analysis/business-logic-v1.1.md`)*.

**Speaker Notes:**
> Our market opportunity is anchored on verified official Philippine institutional counts priced at our modeled PHP 2,500/team/month (PHP 30,000/year) SaaS baseline from feasibility-analysis.md. Total Addressable Market (TAM): 1,853 Philippine public institutions — 113 State Universities and Colleges (CHED), 16 Department of Agriculture Regional Field Offices (DA), and 1,724 Local Government Units comprising 82 provinces, 149 cities, and 1,493 municipalities (PSA PSGC) — representing PHP 55.59M/year in baseline SaaS potential. Serviceable Available Market (SAM): 211 priority regional and university institutions (113 SUCs + 16 DA RFOs + 82 provincial agriculture offices), representing PHP 6.33M/year. Serviceable Obtainable Market (SOM): growing conservatively from 4 pilot SUC/LGU teams in Years 1–2, to 12 regional SUC/DA offices in Years 3–5, to 25 national research teams in Years 6–10 (just 11.8% of SAM and 1.3% of TAM) — yielding PHP 750,000/year in recurring SaaS subscriptions and PHP 1.37M/year in total modeled revenue when onboarding, enterprise customization, and anonymized k >= 5 API access are included. National policy tailwinds reinforce adoption: PD 1107 mandates root crop centers at VSU (PhilRootcrops) and BSU; PDP 2023–2028 prioritizes digital agriculture; and RA 10173 rewards privacy-by-design systems.

**Supporting Repository Artifacts:**
- `agora-ping-specs/planning/feasibility-analysis.md` (TAM 1,853 = PHP 55.59M/yr; SAM 211 = PHP 6.33M/yr; SOM 25 teams = 11.8% SAM = PHP 750K/yr SaaS / PHP 1.37M/yr total modeled; adoption ramp 4 → 12 → 25)
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§10 Pitch & Feasibility Alignment)
- `agora-ping-specs/planning/sense-making.md` (PD 1107, NEDA PDP 2023–2028, RA 10173, NPC Circular 2023-04)

---

### Slide 5 — Business Model

**Layout & Visuals:** Warm ivory ground (`#F8F6F0`) with 4 color-coded pricing cards (forest green top bars for `Y1+ · MVP`; terracotta top bars for `Y3+/Y4+ · post-MVP`), native forest-green annual revenue chart (`170K → 640K → 760K → 1.37M`), deep forest-green Year-0 startup card, and warm-terracotta Year 3 sensitivity + RA 12009 procurement fit card.

**On-Slide Text & Sizes (Exported PPTX):**
- **Title:** `Business model: institutions subscribe` — *Montserrat Bold, 36 pt*
- **Card 1:** `Y1+ · MVP` (*Open Sans Bold, 18 pt*) / `Institutional SaaS` (*Montserrat Bold, 24 pt*) / `PHP 2,500` (*Montserrat Bold, 27 pt*) / `per team / mo` (*Open Sans, 18 pt*)
- **Card 2:** `Y1+ · MVP` (*Open Sans Bold, 18 pt*) / `Station Setup` (*Montserrat Bold, 24 pt*) / `PHP 25,000` (*Montserrat Bold, 27 pt*) / `per station / yr` (*Open Sans, 18 pt*)
- **Card 3:** `Y3+ · post-MVP` (*Open Sans Bold, 18 pt*) / `Enterprise Custom` (*Montserrat Bold, 24 pt*) / `PHP 180K–200K` (*Montserrat Bold, 27 pt*) / `per contract` (*Open Sans, 18 pt*)
- **Card 4:** `Y4+ · post-MVP` (*Open Sans Bold, 18 pt*) / `k ≥ 5 Trait API` (*Montserrat Bold, 24 pt*) / `PHP 40,000` (*Montserrat Bold, 27 pt*) / `per org / yr` (*Open Sans, 18 pt*)
- **Native Bar Chart:** `Modeled annual revenue` — `Year 1–2: PHP 170K`, `Year 3: PHP 640K`, `Year 4–5: PHP 760K`, `Year 6–10: PHP 1.37M`
- **Startup Card:** `PHP 38,500` (*Montserrat Bold, 39.75 pt*) / `Year-0 startup outlay · Free offline app · Zero Financial Bait` (*Open Sans, 18 pt*)
- **Profitability & Procurement Card:**
  - `Year 3 — Positive net cash flow` (*Montserrat Bold, 24 pt*)
  - `(2-founder Conv. Tech, NPV -PHP 703K); payback & +PHP 1.08M NPV in 1-founder lean model.` (*Open Sans, 18 pt*)
  - `PHP 55K/yr Y1 bundle fits RA 12009 PHP 2M Small Value Procurement cap` (*Open Sans Bold, 18 pt*)

**`[MISSING EVIDENCE]` Flags on Slide 5:** None *(RA 12009 Section 34 Small Value Procurement ceiling of PHP 2,000,000 verified and coordinated into `planning/feasibility-analysis.md` and `analysis/business-logic-v1.1.md`; speaker notes transparently state pilot LOIs with SUCs/VSU are planned next)*.

**Speaker Notes:**
> Agora Ping follows a non-extractive institutional B2G/B2B SaaS model consistent with our Zero Financial Bait policy: individual field enumerators use the offline Android characterization app for free with no ads, no gamified payouts, and no unconsented data resale, while institutions pay via GCash, Maya, or bank transfer. Four revenue streams are modeled in our Feasibility Analysis (Years 0–10, 10% discount rate): (1) Institutional SaaS at PHP 2,500/team/month starting Year 1 (MVP; 4 -> 12 -> 25 teams), (2) Station onboarding and descriptor deck setup at PHP 25,000/station/year starting Year 1 (MVP; 2 -> 4 stations/yr), (3) Enterprise customization such as R/STAR/genebank export adapters at PHP 180K–200K/contract starting Year 3 (post-MVP, deferred requirement -8), and (4) Anonymized k >= 5 regional trait API access at PHP 40,000/org/year starting Year 4 (post-MVP, deferred requirement -9). On institutional pricing feasibility: our combined Year-1 institutional bundle (PHP 30,000/yr SaaS + PHP 25,000 setup = PHP 55,000/yr) is just 2.75% of the PHP 2,000,000 Small Value Procurement ceiling under Republic Act No. 12009 Section 34 (New Government Procurement Act, signed July 2024), enabling streamlined SUC/DA/LGU procurement with a single price quotation without full public bidding; pilot LOIs with SUCs/VSU are planned next. Modeled annual revenue scales from PHP 170K (Y1–2) to PHP 640K (Y3), PHP 760K (Y4–5), and PHP 1.37M (Y6–10) on a lean PHP 38,500 Year-0 startup outlay. To stay transparent on profitability: the 2-founder Conservative + Conventional Tech scenario achieves early positive net cash flow in Year 3 before Year 4 full founder salaries step up (10-year NPV -PHP 703,280; or -PHP 1,814,757 under Conservative + Default), while the leaner 1-founder Technical Lead sensitivity reaches payback in Year 3 with NPV +PHP 1,082,153.

**Supporting Repository Artifacts:**
- `agora-ping-specs/planning/feasibility-analysis.md` (All 4 inflow streams, Year 0–10 outflows, PHP 38,500 Year-0 outlay, NPV sensitivities, RA 12009 Sec. 34 SVP procurement fit)
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§5.2 Zero Financial Bait, §10 Pitch & Feasibility Alignment)
- `agora-ping-specs/analysis/business-requirements.md` (UR 9 / FR 9; deferred `-8` and `-9`)
- `agora-ping-specs/design/db-schema/v1.0.2.sql` (`institutional_workspace`, `workspace_subscription`)

---

### Slide 6 — Team

**Layout & Visuals:** Warm ivory ground (`#F8F6F0`) with 3 elevated white role cards (Card 1 features a circular studio headshot of Gian Suico with a sage ring; Cards 2 and 3 feature sage avatar badges for planned post-pilot roles) above a deep forest-green execution-readiness banner and sage/terracotta stack pills.

**On-Slide Text & Sizes (Exported PPTX):**
- **Title:** `Team Apokbits` — *Montserrat Bold, 36 pt*
- **Role Card 1 (Founder):**
  - Circular headshot photo (`Gian Suico`)
  - `Gian Suico` (*Montserrat Bold, 24 pt*) / `Project Manager & Solo Builder · BSCS, VSU · Specs, schema & MVP` (*Open Sans, 18 pt*)
- **Role Card 2 (Planned Role):**
  - `Lead Developer` (*Montserrat Bold, 24 pt*) / `Covered by founder for MVP · Dedicated post-pilot role` (*Open Sans, 18 pt*)
- **Role Card 3 (Planned Role):**
  - `Test Lead` (*Montserrat Bold, 24 pt*) / `Covered by founder for MVP · Independent QA on release` (*Open Sans, 18 pt*)
- **Execution Banner Heading:** `Execution readiness — specs & architecture completed (pre-code)` — *Montserrat Bold, 24 pt*
- **5 Verified Execution Metrics:**
  - `35` (*Montserrat Bold, 39.75 pt*) / `STEEPLE sources` (*Open Sans, 18 pt*)
  - `19` (*Montserrat Bold, 39.75 pt*) / `functional reqs` (*Open Sans, 18 pt*)
  - `26` (*Montserrat Bold, 39.75 pt*) / `use-case processes` (*Open Sans, 18 pt*)
  - `16` (*Montserrat Bold, 39.75 pt*) / `hardened DB tables` (*Open Sans, 18 pt*)
  - `191` (*Montserrat Bold, 39.75 pt*) / `IFPUG function pts` (*Open Sans, 18 pt*)
- **Planned Stack Pills:** `Kotlin` · `Next.js` · `TypeScript` · `Supabase` — *Open Sans Bold, 18 pt*

**`[MISSING EVIDENCE]` Flags on Slide 6:** None *(solo MVP founder Gian Suico, headshot, and multi-hat coverage synced to `analysis/business-logic-v1.1.md`, `00_INDEX.md`, and `15_KNOWN_LIMITATIONS.md`; aligned with the 1-founder lean model in `planning/feasibility-analysis.md`)*.

**Speaker Notes:**
> Team Apokbits is currently led by solo student founder Gian Suico (BSCS, Visayas State University), acting as Project Manager while covering the Lead Developer and Test Lead responsibilities during the initial MVP phase — directly matching the lean 1-founder conservative strategy in our Feasibility Analysis (which reaches payback in Year 3 with NPV +PHP 1,082,153 and zero third-party development outsourcing). Dedicated Lead Developer and Test Lead collaborators are planned post-pilot, while independent external testers validate published release bundles under our maturity-based Git promotion workflow (main -> beta -> release -> production). Why can this solo-led team execute? Before writing application code, we completed an end-to-end engineering foundation: 35 verified STEEPLE sources, 19 functional requirements mapped from 9 user requirements (with 9 non-essential features deliberately deferred to protect time-to-market), 26 use-case processes across 10 top-level workflows, a hardened 16-table Supabase PostgreSQL schema (v1.0.0 to v1.0.2 with 16 enums, 9 column-safe public views, RLS lockdowns, and automated triggers), and tri-method functional sizing at 191 IFPUG UFP (290.8 SFP, 195 CFP) across Kotlin, Next.js, TypeScript, and Supabase. Runtime application code and live PostgreSQL execution are the immediate next implementation milestones.

**Supporting Repository Artifacts:**
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§1 Team `Apokbits`, solo MVP founder `Gian Suico`, multi-hat MVP coverage & planned post-pilot roles)
- `agora-ping-specs/planning/feasibility-analysis.md` (1-founder lean model: `+PHP 1,082,153` NPV, payback in Year 3, zero third-party dev outsourcing)
- `agora-ping-specs/analysis/Manuscript Draft.docx` (§3.1–3.6, §7.1 Effort Estimation: 191 UFP, 290.8 SFP, 195 CFP, pre-code status)
- `agora-ping-specs/planning/sense-making.md` (35 sources), `agora-ping-specs/analysis/business-requirements.md` (19 FRs), `agora-ping-specs/analysis/use-case-model.md` (26 processes), `agora-ping-specs/design/db-schema/v1.0.0.sql`–`v1.0.2.sql` & `agora-ping-specs/development/skills/07_DATABASE.md` (16 tables), `agora-ping-specs/analysis/project-estimation.md` (191 UFP), `agora-ping-specs/development/git-guidelines.md` (stage gates & independent testers on `release`), `agora-ping-specs/development/skills/01_ARCHITECTURE.md` & `15_KNOWN_LIMITATIONS.md`

---

### Slide 7 — Call to Action

**Layout & Visuals:** Deep forest-green (`#16382C`) closing slide with warm harvest-gold headline, sage accent bar, 3 action cards, and bottom contact/repository bar.

**On-Slide Text & Sizes (Exported PPTX):**
- **Title:** `Take root crop data off paper.` — *Montserrat Bold, 39.75 pt*
- **Action Card 1:** `Join our 4-team pilot` — *Montserrat Bold, 25.5 pt*
- **Action Card 2:** `Field-test the offline wizard` — *Montserrat Bold, 25.5 pt*
- **Action Card 3:** `Shape the v1.0 descriptor decks` — *Montserrat Bold, 25.5 pt*
- **Contact Line (left):** `Contact: 24-1-00321@vsu.edu.ph` — *Open Sans, 18 pt*
- **Repository Link (right):** `github.com/kindocarloo/agora-ping-specs` — *Open Sans Bold, 18 pt*

**`[MISSING EVIDENCE]` Flags on Slide 7:** None *(verified contact email `24-1-00321@vsu.edu.ph` synced to `business-logic-v1.1.md`)*.

**Speaker Notes:**
> Let's take root crop characterization off paper — without sacrificing rural usability or farmer privacy. Team Apokbits invites State Universities and Colleges (SUCs), Department of Agriculture research stations, and Local Government Unit agricultural teams to partner with us across three concrete next steps: (1) join our modeled 4-team institutional pilot, (2) field-test the offline sequential Android trait wizard and zero-PII AP1 QR labeling workflow once our first build launches, and (3) help review and shape our canonical v1.0 core descriptor decks for Cassava, Sweet Potato, Taro, and Yam. Reach Team Apokbits at 24-1-00321@vsu.edu.ph, and inspect all living specifications, database schemas, and governance guidelines at github.com/kindocarloo/agora-ping-specs.

**Supporting Repository Artifacts:**
- `agora-ping-specs/analysis/business-logic-v1.1.md` (§1 team contact, offline sequential wizard, canonical v1.0 core descriptor decks)
- `agora-ping-specs/planning/feasibility-analysis.md` (4-team SUC/LGU pilot, PhilRootcrops/VSU demos)
- `agora-ping-specs/development/skills/01_ARCHITECTURE.md` (`github.com/kindocarloo/agora-ping-specs`)

---

## 3. Evidence Completion Summary (Zero `[MISSING EVIDENCE]` Flags Remaining)

All 7 slides are now backed by verified repository artifacts and primary sources, with **zero remaining `[MISSING EVIDENCE]` flags**:

- **Slides 1 & 7 — Team Contact:** Filled with verified repository contact `24-1-00321@vsu.edu.ph`, added to `agora-ping-specs/analysis/business-logic-v1.1.md` §1.
- **Slide 2 — Quantitative Evidence:** Filled with verified peer-reviewed statistics from existing STEEPLE sources — **+22% input adoption odds & +4% crop yields** (Fabregas, Kremer, & Schilbach, 2019, *Science*) and **6.06 t/ha average Philippine cassava yield / ~68% labor & rental cost share** (Onsay, 2021, *IOP Conf. Ser.*) — synced directly into `agora-ping-specs/planning/sense-making.md` (Rows 1 & 14).
- **Slide 3 — Software Mockups:** 3 high-DPI sample UI mockups created, saved under `agora-ping-specs/analysis/mockups/`, clearly marked `SAMPLE UI MOCKUP`, and embedded into Slide 3 (to be replaced with live app screenshots once runtime code is implemented).
- **Slide 4 — TAM / SAM / SOM:** Calculated bottom-up from official Philippine agency counts at the modeled `PHP 30,000/yr` SaaS rate — **TAM: 1,853 PH public institutions = PHP 55.59M/yr** (`113` SUCs via CHED + `16` DA RFOs via DA + `1,724` LGUs [`82` provinces, `149` cities, `1,493` municipalities] via PSA PSGC), **SAM: 211 priority institutions = PHP 6.33M/yr** (`113` SUCs + `16` DA RFOs + `82` provinces), **SOM: 25 teams (11.8% of SAM) = PHP 750K/yr SaaS / PHP 1.37M/yr total modeled (Y6–10)** — coordinated into `agora-ping-specs/planning/feasibility-analysis.md` and `business-logic-v1.1.md`.
- **Slide 5 — Pricing & Procurement Feasibility:** Grounded in **Republic Act No. 12009 Section 34 (New Government Procurement Act, 2024)** — Year-1 institutional bundle (`PHP 55K/yr` SaaS + setup) is `2.75%` of the **PHP 2,000,000 Small Value Procurement cap** (requiring at least 1 quotation) — coordinated into `agora-ping-specs/planning/feasibility-analysis.md` and `business-logic-v1.1.md` (while transparently noting pilot LOIs with SUCs/VSU are planned).
- **Slide 6 — Team:** Updated with solo MVP founder **Gian Suico** (BSCS, Visayas State University — Project Manager covering Lead Developer & Test Lead for MVP, with studio headshot embedded and dedicated post-pilot roles clearly labeled), coordinated into `agora-ping-specs/analysis/business-logic-v1.1.md`, `00_INDEX.md`, and `15_KNOWN_LIMITATIONS.md`, and aligned with the 1-founder lean model in `planning/feasibility-analysis.md`. *(Reminder: update `Manuscript Draft.docx` cover/§7.2 if submitting solo.)*
