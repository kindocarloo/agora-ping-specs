# Business Requirements

TITLE: Development of an Android and Web-based Offline-First Root Crop Trait Characterization and Community Data-Sharing Platform using Kotlin, Next.js, TypeScript, and Supabase for Root Crop Researchers and Agricultural Communities
TEAM: <Team Name>

## Requirements

```
# Requirements Determination

## User Requirements
1. The users can sign up, sign in, and sign out securely using Google Sign-In for online features while keeping offline field characterization usable without mandatory login.
2. Administrators will be able to manage user accounts, assign user roles across system administrator, administrator, moderator, and researcher levels, and enforce temporary publishing holds.
3. The users can record root crop morphological and agronomic traits sequentially one trait per screen offline using standardized versioned descriptor decks for cassava, sweet potato, taro, and yam.
3.1. The users can group consecutive mixed-crop specimens into local field sessions and review, edit, or delete local specimen records before export or sync.
3.2. Administrators will be able to publish and manage immutable versioned trait descriptor decks and coarse geographic zone polygon lists.
4. The app will generate offline zero-PII QR specimen labels with human-readable fallback text and let users share, print, or scan labels to retrieve and update specimens across field, harvest, and laboratory stages.
5. The app will automatically encode recorded traits into standard numeric research codes and let users export analysis-ready per-crop CSV and JSON datasets with matching codebooks offline.
6. The users can opt in explicitly to sync selected local specimens online with automatic generalization of exact plot coordinates into coarse geographic zones and withdraw consent at any time.
7. The users can explore anonymized community root crop samples and view threshold-gated regional trait summaries filtered by crop type, trait profile, and coarse geographic zone.
8. The users can flag inaccurate or misclassified public samples and enable moderators to review auto-hidden entries, uphold or restore records, and issue private guideline hits without public reputation scores.
9. Administrators will be able to manage institutional research workspaces, onboarding setup records, subscription status, privacy disclosures, and transient draft retention schedules.
---
-1. The app will maintain a consistent, low-literacy, mobile-first look and feel across Android and Web interfaces.
-2. The app will deliver fast offline wizard responsiveness and reliable low-bandwidth synchronization on budget Android devices in rural areas.
-3. The app will provide in-app user guides, contextual help, and multi-language localization including Philippine regional languages.
-4. The app will support crop photo capture, image storage, and automated computer-vision trait classification.
-5. The app will support custom Bluetooth and thermal label printer SDK integrations beyond Android native sharing and printing.
-6. The app will support real-time multi-device collaborative editing and conflict-free live merging of field sessions.
-7. The app will provide built-in statistical analysis and charting tools such as ANOVA inside the application.
-8. The app will provide bespoke institutional genebank adapters and custom third-party enterprise software integrations.
-9. The app will provide a metered external developer API for paid third-party access to anonymized regional trait datasets.

## Functional Requirements
1. Google Sign-In Authentication: The system shall allow the users to sign up, sign in, and sign out securely with Google Sign-In for online sync, publishing, flagging, consent management, and administrative actions.
1. Offline Guest Access: The system shall allow the users to open and use offline trait characterization, QR labeling, local editing, and dataset export without internet connectivity or mandatory login.
2. Account and Role Management: The system shall allow the users to create, update, deactivate, and assign roles to user accounts when acting as administrators.
2. Publishing Hold Enforcement: The system shall allow the users to place or lift private temporary publishing review holds on accounts that reach the confirmed guideline-hit threshold when acting as administrators or moderators.
3. Sequential Trait Characterization Wizard: The system shall allow the users to select a root crop and record morphological and agronomic traits one plant part and one trait per screen with official categorical options, numeric range validation, back-navigation, and skip handling encoded as NA or null.
3. Bundled Offline Descriptor Cache: The system shall allow the users to characterize specimens offline on first install using a bundled core trait deck and cache newer published deck versions automatically when online.
3.1. Field Session Management: The system shall allow the users to group consecutive mixed-crop specimens under a local session with date and optional accession labels and review, edit, or delete local specimens before export or sync.
3.2. Descriptor Deck and Zone Administration: The system shall allow the users to publish immutable versioned crop trait decks and maintain coarse geographic zone polygon reference lists when acting as system administrators or administrators.
4. Offline QR Specimen Label Generator: The system shall allow the users to generate non-PII, zero-GPS QR specimen labels paired with human-readable fallback text and export single labels or per-session printable PDF sheets through Android native sharing and printing.
4. Offline QR Specimen Scanner: The system shall allow the users to scan physical QR specimen labels offline to open and update matching local records across growth and harvest stages or perform read-only lookup for synced public specimens when online.
5. Automated Statistical Code Export: The system shall allow the users to automatically map recorded traits to official numeric research codes, sanitize spreadsheet formula characters, and export per-crop CSV and JSON tables with matching deck codebooks for R, Weka, and STAR offline.
6. Explicit Opt-In Specimen Sync: The system shall allow the users to keep specimens local by default, grant explicit opt-in consent to queue selected records for idempotent online sync with revision tracking, and generalize exact plot coordinates into coarse zone polygons while discarding exact coordinates.
6. Consent Withdrawal and Deletion: The system shall allow the users to view their active sharing consents and withdraw consent at any time to remove their synced anonymized specimens from public access.
7. Anonymized Community Sample Explorer: The system shall allow the users to browse and filter anonymized community root crop samples by crop type, trait profile, and coarse geographic zone on Web and Android.
7. Threshold-Gated Regional Trait Summaries: The system shall allow the users to view aggregated regional trait averages only when a crop and coarse geographic zone bucket meets the minimum sample aggregation threshold.
8. Community Sample Flagging: The system shall allow the users to submit at most one community-guideline flag per authenticated account on a public specimen for misclassified crops or malformed traits and automatically hide specimens that reach the flag threshold.
8. Private Guideline-Hit Moderation Queue: The system shall allow the users to review auto-hidden flagged specimens, uphold or restore visibility, and record private guideline hits without displaying public reputation scores when acting as moderators.
9. Institutional Workspace and Subscription Management: The system shall allow the users to manage institutional research workspaces, partner station onboarding setup records, and subscription statuses for research organizations when acting as administrators.
9. Privacy Portal and Retention Governance: The system shall allow the users to view public privacy disclosures and retention schedules and configure transient draft retention windows and system backups when acting as administrators or system administrators.
```
