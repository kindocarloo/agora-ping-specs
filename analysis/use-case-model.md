# Use Case Model

TITLE: Development of an Android and Web-based Offline-First Root Crop Trait Characterization and Community Data-Sharing Platform using Kotlin, Next.js, TypeScript, and Supabase for Root Crop Researchers and Agricultural Communities
TEAM: <Team Name>

## Diagram

```
# Use case diagram

## Use cases
A. Authenticate user: Sign in with Google for online features
    a. Continue offline without login
B. Manage user accounts: Maintain accounts, roles, and publishing holds
    b. Assign user roles
    c. Enforce publishing hold
C. Characterize root crop traits: Record morphological and agronomic traits sequentially offline
    d. Manage local field sessions
    e. Cache published descriptor decks
D. Manage descriptor decks and zones: Publish immutable trait decks and coarse geographic zone lists
E. Manage offline QR specimen labels: Generate, print, and scan zero-PII QR tags
    f. Generate and export QR labels
    g. Scan QR specimen label
F. Export coded crop datasets: Produce analysis-ready per-crop CSV and JSON files offline
    h. Encode numeric research codes
G. Sync specimens and manage consent: Upload opted-in anonymized samples with coarse zones
    i. Generalize coordinates to coarse zone
    j. Withdraw sharing consent
H. Explore community samples and summaries: Browse anonymized samples and regional trait averages
    k. View threshold-gated regional summaries
I. Moderate flagged community samples: Flag inaccurate entries and review auto-hidden records
    l. Flag inaccurate public sample
    m. Review auto-hidden samples
J. Manage institutional workspaces and governance: Administer workspaces, subscriptions, privacy disclosures, and retention
    n. Manage workspaces and subscriptions
    o. View privacy disclosures and schedules
    p. Configure retention and backups

## Actors
1. Field Researcher
2. Guest
3. Community Reviewer
4. Administrator
5. System Administrator
6. Google Sign-In
7. Android Native Share and Print Service

## Generalizations

## Communications
1 -> {A, C, E, F, G, H, I}
2 -> {H, J}
A <- 6
B <- {4, 5}
D <- {4, 5}
E <- 7
I <- 3
J <- {4, 5}

## Relationships
a <- A
B -> b
c <- B
C -> d
e <- C
E -> f
g <- E
F -> h
G -> i
j <- G
k <- H
I -> {l, m}
J -> {n, o, p}

## Specifications
A:
- pre-condition: The user has an active Google account and an internet connection for online sign-in.
- post-condition: The user is authenticated for online features or continues in offline guest mode.
- exception: If Google Sign-In fails or the device is offline, then show an authentication error with an offline mode option on the sign-in screen.
B:
- pre-condition: The administrator or system administrator is signed in with account management privileges.
- post-condition: The target user account status, assigned role, or publishing hold is saved.
- exception: If the role assignment is invalid or the account does not exist, then show a validation error on the user management page.
C:
- pre-condition: The Android app has a bundled or cached descriptor deck for the selected root crop.
- post-condition: The characterized specimen is saved locally inside the active field session.
- exception: If a numeric trait value falls outside the descriptor range, then show a range validation error on the trait wizard screen.
D:
- pre-condition: The administrator or system administrator is signed in on the web administration portal.
- post-condition: The new immutable descriptor deck version or updated coarse zone polygon list is published.
- exception: If a published descriptor deck is modified in place or fails validation, then show an immutability error on the descriptor management page.
E:
- pre-condition: The specimen record exists locally in the Android app or as a synced public sample.
- post-condition: The zero-PII QR label is exported through native sharing or the scanned specimen record opens.
- exception: If a scanned QR tag does not match any local or online public specimen, then show a specimen not found message on the scanner screen.
F:
- pre-condition: The active local field session contains at least one completed specimen record.
- post-condition: The numerically encoded per-crop CSV or JSON file and matching codebook are saved locally.
- exception: If the session has no completed specimens or device storage is unavailable, then show an export error on the export screen.
G:
- pre-condition: The field researcher is signed in with Google Sign-In and has an internet connection.
- post-condition: Selected opted-in specimens are synced with coarse geographic zones or withdrawn from public access.
- exception: If the network drops or the account is under a publishing hold, then show a sync status notice on the sync queue screen.
H:
- pre-condition: The user opens the community sample explorer on Web or Android with internet access.
- post-condition: Matching anonymized community samples and eligible regional trait summaries are displayed.
- exception: If a crop and coarse zone bucket has fewer samples than the minimum aggregation threshold, then show an insufficient sample notice on the regional summary panel.
I:
- pre-condition: The field researcher or community reviewer is signed in with appropriate moderation permissions.
- post-condition: The sample flag is recorded, threshold-breaching samples are hidden, or the moderator decision is saved.
- exception: If the user has already flagged the same specimen, then show a duplicate flag error on the sample detail page.
J:
- pre-condition: The user accesses the public regulatory portal or an administrator signs in to the governance console.
- post-condition: Public privacy disclosures are displayed or workspace, subscription, retention, and backup settings are saved.
- exception: If a retention window or subscription status update is invalid, then show a configuration error on the governance page.

## Basic flow
A:
1. The field researcher opens the sign-in screen and selects Google Sign-In. -> The app redirects to Google Sign-In.
2. The field researcher chooses a Google account and confirms access. -> {"Google Sign-In verifies the token.", "The system creates an authenticated session and loads the workspace."}
B:
1. The administrator opens the user management page and selects an account. -> The system displays the account profile, role, and hold status.
2. The administrator updates the account role or publishing hold and saves changes. -> {"The system validates the permissions.", "The system stores the updated account record."}
C:
1. The field researcher starts a local field session and selects a root crop. -> The app loads the versioned descriptor deck for that crop.
2. The field researcher enters each trait or selects skip across plant parts and submits the specimen. -> {"The app validates each input against the deck.", "The app commits the specimen locally and returns to crop selection."}
D:
1. The system administrator uploads a new descriptor deck version or updates the coarse zone list. -> The system validates schema structure and immutability rules.
2. The system administrator confirms publication. -> {"The system publishes the immutable deck or zone list.", "The system makes the update available for client caching."}
E:
1. The field researcher selects a saved specimen and requests a QR label. -> {"The app generates a zero-PII QR code with human-readable fallback text.", "The app opens Android Native Share and Print Service for PNG or PDF output."}
2. The field researcher scans a printed QR tag during harvest or laboratory work. -> The app opens the matching specimen record for viewing or trait updates.
F:
1. The field researcher opens a local field session and selects CSV or JSON export. -> The app maps recorded traits to official numeric research codes and sanitizes formula characters.
2. The field researcher confirms export. -> {"The app writes per-crop dataset files.", "The app generates the matching deck version codebook locally."}
G:
1. The field researcher selects local specimens and grants explicit opt-in consent to sync. -> {"The system generalizes exact plot coordinates to a coarse zone polygon and discards raw coordinates.", "The system upserts the anonymized specimens with revision tracking."}
2. The field researcher revokes consent for a previously synced specimen. -> The system removes the anonymized specimen from public access.
H:
1. The user selects crop type, trait profile, and coarse geographic zone filters in the explorer. -> The system queries matching anonymized public specimens.
2. The user opens the regional summary view. -> The system displays aggregated trait averages for buckets that meet the minimum sample threshold.
I:
1. The field researcher submits a guideline flag on an inaccurate public sample. -> {"The system records the flag.", "The system auto-hides the sample if the flag threshold is reached."}
2. The community reviewer inspects the auto-hidden sample in the moderation queue and upholds or restores it. -> {"The system updates sample visibility.", "The system logs a private guideline hit when the flag is upheld."}
J:
1. The guest opens the regulatory portal. -> The system displays public privacy disclosures and retention schedules.
2. The administrator updates an institutional workspace, subscription status, retention schedule, or backup setting and saves. -> {"The system validates the configuration.", "The system applies the updated governance and workspace settings."}
```
