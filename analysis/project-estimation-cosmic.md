# Project Estimation (COSMIC)

TITLE: Development of an Android and Web-based Offline-First Root Crop Trait Characterization and Community Data-Sharing Platform using Kotlin, Next.js, TypeScript, and Supabase for Root Crop Researchers and Agricultural Communities
TEAM: <Team Name>

## Estimate

```
# Project Estimation (Target)
agora-ping

## Data List
Data Group
Google Identity Profile
User Accounts
Root Crop Descriptor Decks
Coarse Geographic Zones
Field Sessions
Root Crop Specimens
Sharing Consents
Sample Flags and Guideline Hits
Institutional Workspaces and Subscriptions
Privacy Disclosures and Governance Settings

## Process List
Process,Functional Process,Layer,Trigger,User
Authenticate user,Sign in with Google,Back-end,User submits Google Sign-In credentials,Field Researcher
Authenticate user,Sign out,Back-end,User initiates sign out,Field Researcher
Authenticate user: Continue offline without login,Enter offline mode,Front-end (Android),User selects offline mode without login,Field Researcher
Manage user accounts,View user accounts,Front-end (Web),Administrator opens user management list,Administrator
Manage user accounts,Create or update user account,Back-end,Administrator submits user account details,Administrator
Manage user accounts,Deactivate user account,Back-end,Administrator requests account deactivation,Administrator
Manage user accounts: Assign user roles,Assign user role,Back-end,Administrator selects new role for account,Administrator
Manage user accounts: Enforce publishing hold,Place publishing hold,Back-end,Confirmed hits reach threshold or administrator triggers hold,Administrator
Manage user accounts: Enforce publishing hold,Lift publishing hold,Back-end,Administrator clears active publishing hold,Administrator
Characterize root crop traits,Record specimen traits,Front-end (Android),Researcher completes sequential trait wizard for a crop,Field Researcher
Characterize root crop traits,Update specimen traits,Front-end (Android),Researcher submits edited or harvest-stage traits for specimen,Field Researcher
Characterize root crop traits: Manage local field sessions,Create field session,Front-end (Android),Researcher starts a new local field session,Field Researcher
Characterize root crop traits: Manage local field sessions,Review session specimens,Front-end (Android),Researcher opens a local field session,Field Researcher
Characterize root crop traits: Manage local field sessions,Edit local specimen draft,Front-end (Android),Researcher modifies local specimen draft metadata,Field Researcher
Characterize root crop traits: Manage local field sessions,Delete local specimen draft,Front-end (Android),Researcher deletes a local specimen draft,Field Researcher
Characterize root crop traits: Cache published descriptor decks,Cache published decks,Front-end (Android),Device connects online and checks for newer deck versions,Field Researcher
Manage descriptor decks and zones,Publish trait descriptor deck,Back-end,System administrator submits new trait deck version,System Administrator
Manage descriptor decks and zones,Retire trait descriptor deck,Back-end,System administrator retires a superseded published deck,System Administrator
Manage descriptor decks and zones,Maintain coarse geographic zone,Back-end,Administrator creates or updates a coarse zone polygon,Administrator
Manage descriptor decks and zones,Deactivate coarse geographic zone,Back-end,Administrator archives an obsolete coarse zone,Administrator
Manage offline QR specimen labels,Open QR label workflow,Front-end (Android),Researcher selects a specimen or session for QR labeling,Field Researcher
Manage offline QR specimen labels: Generate and export QR labels,Export single QR label,Front-end (Android),Researcher requests PNG or PDF export for one specimen,Field Researcher
Manage offline QR specimen labels: Generate and export QR labels,Export session QR label sheet,Front-end (Android),Researcher requests per-session printable PDF label sheet,Field Researcher
Manage offline QR specimen labels: Scan QR specimen label,Scan local specimen QR,Front-end (Android),Researcher scans a physical AP1 QR tag offline,Field Researcher
Manage offline QR specimen labels: Scan QR specimen label,Lookup synced public QR,Back-end,Researcher scans an unknown device QR tag while online,Field Researcher
Export coded crop datasets,Export per-crop dataset file,Front-end (Android),Researcher requests offline CSV or JSON export,Field Researcher
Export coded crop datasets,Export deck version codebook,Front-end (Android),Researcher confirms dataset export with codebook,Field Researcher
Export coded crop datasets: Encode numeric research codes,Map traits to numeric codes,Front-end (Android),Dataset export triggers automated research-code encoding,Field Researcher
Sync specimens and manage consent,Queue opted-in specimens,Front-end (Android),Researcher selects local specimens and grants opt-in consent,Field Researcher
Sync specimens and manage consent,Upsert opted-in sync batch,Back-end,Connected Android device pushes queued specimens to API,Field Researcher
Sync specimens and manage consent,View active sharing consents,Front-end (Web),Researcher opens consent management screen,Field Researcher
Sync specimens and manage consent: Generalize coordinates to coarse zone,Resolve coarse zone polygon,Back-end,Sync ingestion receives transient exact plot coordinates,Field Researcher
Sync specimens and manage consent: Withdraw sharing consent,Revoke sharing consent,Back-end,Researcher withdraws consent for a synced specimen,Field Researcher
Explore community samples and summaries,Filter anonymized samples,Front-end (Web),User applies crop trait profile and coarse zone filters,Guest
Explore community samples and summaries,View anonymized sample detail,Front-end (Web),User selects a public sample from the explorer,Guest
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Back-end,User opens regional trait summary panel for a crop and zone,Guest
Moderate flagged community samples,View moderation queue,Front-end (Web),Community reviewer opens auto-hidden samples queue,Community Reviewer
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Back-end,Researcher flags a misclassified or malformed public specimen,Field Researcher
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Back-end,Community reviewer confirms violation on an auto-hidden specimen,Community Reviewer
Moderate flagged community samples: Review auto-hidden samples,Restore hidden sample,Back-end,Community reviewer dismisses flags and restores specimen,Community Reviewer
Manage institutional workspaces and governance,View governance dashboard,Front-end (Web),Administrator opens institutional governance console,Administrator
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Maintain institutional workspace,Back-end,Administrator creates or updates a research workspace,Administrator
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Record station onboarding setup,Back-end,Administrator logs partner station onboarding details,Administrator
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Update subscription status,Back-end,Administrator updates organization subscription tier or status,Administrator
Manage institutional workspaces and governance: View privacy disclosures and schedules,View public privacy portal,Front-end (Web),User opens regulatory disclosures and schedules page,Guest
Manage institutional workspaces and governance: Configure retention and backups,Publish privacy disclosure,Back-end,Administrator publishes a new versioned privacy notice,Administrator
Manage institutional workspaces and governance: Configure retention and backups,Update retention settings,Back-end,Administrator updates draft retention or aggregation thresholds,Administrator
Manage institutional workspaces and governance: Configure retention and backups,Configure system backups,Back-end,System administrator updates backup schedule configuration,System Administrator

## Movement List
Process,Functional Process,Movement,Data Group
Authenticate user,Sign in with Google,Entry,Google Identity Profile
Authenticate user,Sign in with Google,Read,User Accounts
Authenticate user,Sign in with Google,Write,User Accounts
Authenticate user,Sign in with Google,Exit,User Accounts
Authenticate user,Sign out,Entry,User Accounts
Authenticate user,Sign out,Write,User Accounts
Authenticate user,Sign out,Exit,User Accounts
Authenticate user: Continue offline without login,Enter offline mode,Entry,Root Crop Descriptor Decks
Authenticate user: Continue offline without login,Enter offline mode,Read,Root Crop Descriptor Decks
Authenticate user: Continue offline without login,Enter offline mode,Exit,Root Crop Descriptor Decks
Manage user accounts,View user accounts,Entry,User Accounts
Manage user accounts,View user accounts,Read,User Accounts
Manage user accounts,View user accounts,Exit,User Accounts
Manage user accounts,Create or update user account,Entry,User Accounts
Manage user accounts,Create or update user account,Write,User Accounts
Manage user accounts,Create or update user account,Exit,User Accounts
Manage user accounts,Deactivate user account,Entry,User Accounts
Manage user accounts,Deactivate user account,Read,User Accounts
Manage user accounts,Deactivate user account,Write,User Accounts
Manage user accounts,Deactivate user account,Exit,User Accounts
Manage user accounts: Assign user roles,Assign user role,Entry,User Accounts
Manage user accounts: Assign user roles,Assign user role,Read,User Accounts
Manage user accounts: Assign user roles,Assign user role,Write,User Accounts
Manage user accounts: Assign user roles,Assign user role,Exit,User Accounts
Manage user accounts: Enforce publishing hold,Place publishing hold,Entry,User Accounts
Manage user accounts: Enforce publishing hold,Place publishing hold,Read,Sample Flags and Guideline Hits
Manage user accounts: Enforce publishing hold,Place publishing hold,Read,Privacy Disclosures and Governance Settings
Manage user accounts: Enforce publishing hold,Place publishing hold,Write,User Accounts
Manage user accounts: Enforce publishing hold,Place publishing hold,Exit,User Accounts
Manage user accounts: Enforce publishing hold,Lift publishing hold,Entry,User Accounts
Manage user accounts: Enforce publishing hold,Lift publishing hold,Read,User Accounts
Manage user accounts: Enforce publishing hold,Lift publishing hold,Write,User Accounts
Manage user accounts: Enforce publishing hold,Lift publishing hold,Exit,User Accounts
Characterize root crop traits,Record specimen traits,Entry,Root Crop Specimens
Characterize root crop traits,Record specimen traits,Read,Root Crop Descriptor Decks
Characterize root crop traits,Record specimen traits,Read,Field Sessions
Characterize root crop traits,Record specimen traits,Write,Root Crop Specimens
Characterize root crop traits,Record specimen traits,Exit,Root Crop Specimens
Characterize root crop traits,Update specimen traits,Entry,Root Crop Specimens
Characterize root crop traits,Update specimen traits,Read,Root Crop Descriptor Decks
Characterize root crop traits,Update specimen traits,Read,Root Crop Specimens
Characterize root crop traits,Update specimen traits,Write,Root Crop Specimens
Characterize root crop traits,Update specimen traits,Exit,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Create field session,Entry,Field Sessions
Characterize root crop traits: Manage local field sessions,Create field session,Write,Field Sessions
Characterize root crop traits: Manage local field sessions,Create field session,Exit,Field Sessions
Characterize root crop traits: Manage local field sessions,Review session specimens,Entry,Field Sessions
Characterize root crop traits: Manage local field sessions,Review session specimens,Read,Field Sessions
Characterize root crop traits: Manage local field sessions,Review session specimens,Read,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Review session specimens,Exit,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Edit local specimen draft,Entry,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Edit local specimen draft,Read,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Edit local specimen draft,Write,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Edit local specimen draft,Exit,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Delete local specimen draft,Entry,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Delete local specimen draft,Read,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Delete local specimen draft,Write,Root Crop Specimens
Characterize root crop traits: Manage local field sessions,Delete local specimen draft,Exit,Root Crop Specimens
Characterize root crop traits: Cache published descriptor decks,Cache published decks,Entry,Root Crop Descriptor Decks
Characterize root crop traits: Cache published descriptor decks,Cache published decks,Read,Root Crop Descriptor Decks
Characterize root crop traits: Cache published descriptor decks,Cache published decks,Write,Root Crop Descriptor Decks
Characterize root crop traits: Cache published descriptor decks,Cache published decks,Exit,Root Crop Descriptor Decks
Manage descriptor decks and zones,Publish trait descriptor deck,Entry,Root Crop Descriptor Decks
Manage descriptor decks and zones,Publish trait descriptor deck,Write,Root Crop Descriptor Decks
Manage descriptor decks and zones,Publish trait descriptor deck,Exit,Root Crop Descriptor Decks
Manage descriptor decks and zones,Retire trait descriptor deck,Entry,Root Crop Descriptor Decks
Manage descriptor decks and zones,Retire trait descriptor deck,Read,Root Crop Descriptor Decks
Manage descriptor decks and zones,Retire trait descriptor deck,Write,Root Crop Descriptor Decks
Manage descriptor decks and zones,Retire trait descriptor deck,Exit,Root Crop Descriptor Decks
Manage descriptor decks and zones,Maintain coarse geographic zone,Entry,Coarse Geographic Zones
Manage descriptor decks and zones,Maintain coarse geographic zone,Write,Coarse Geographic Zones
Manage descriptor decks and zones,Maintain coarse geographic zone,Exit,Coarse Geographic Zones
Manage descriptor decks and zones,Deactivate coarse geographic zone,Entry,Coarse Geographic Zones
Manage descriptor decks and zones,Deactivate coarse geographic zone,Read,Coarse Geographic Zones
Manage descriptor decks and zones,Deactivate coarse geographic zone,Write,Coarse Geographic Zones
Manage descriptor decks and zones,Deactivate coarse geographic zone,Exit,Coarse Geographic Zones
Manage offline QR specimen labels,Open QR label workflow,Entry,Root Crop Specimens
Manage offline QR specimen labels,Open QR label workflow,Read,Root Crop Specimens
Manage offline QR specimen labels,Open QR label workflow,Read,Field Sessions
Manage offline QR specimen labels,Open QR label workflow,Exit,Root Crop Specimens
Manage offline QR specimen labels: Generate and export QR labels,Export single QR label,Entry,Root Crop Specimens
Manage offline QR specimen labels: Generate and export QR labels,Export single QR label,Read,Root Crop Specimens
Manage offline QR specimen labels: Generate and export QR labels,Export single QR label,Exit,Root Crop Specimens
Manage offline QR specimen labels: Generate and export QR labels,Export session QR label sheet,Entry,Field Sessions
Manage offline QR specimen labels: Generate and export QR labels,Export session QR label sheet,Read,Field Sessions
Manage offline QR specimen labels: Generate and export QR labels,Export session QR label sheet,Read,Root Crop Specimens
Manage offline QR specimen labels: Generate and export QR labels,Export session QR label sheet,Exit,Root Crop Specimens
Manage offline QR specimen labels: Scan QR specimen label,Scan local specimen QR,Entry,Root Crop Specimens
Manage offline QR specimen labels: Scan QR specimen label,Scan local specimen QR,Read,Root Crop Specimens
Manage offline QR specimen labels: Scan QR specimen label,Scan local specimen QR,Read,Root Crop Descriptor Decks
Manage offline QR specimen labels: Scan QR specimen label,Scan local specimen QR,Exit,Root Crop Specimens
Manage offline QR specimen labels: Scan QR specimen label,Lookup synced public QR,Entry,Root Crop Specimens
Manage offline QR specimen labels: Scan QR specimen label,Lookup synced public QR,Read,Root Crop Specimens
Manage offline QR specimen labels: Scan QR specimen label,Lookup synced public QR,Read,Root Crop Descriptor Decks
Manage offline QR specimen labels: Scan QR specimen label,Lookup synced public QR,Exit,Root Crop Specimens
Export coded crop datasets,Export per-crop dataset file,Entry,Field Sessions
Export coded crop datasets,Export per-crop dataset file,Read,Field Sessions
Export coded crop datasets,Export per-crop dataset file,Read,Root Crop Specimens
Export coded crop datasets,Export per-crop dataset file,Read,Root Crop Descriptor Decks
Export coded crop datasets,Export per-crop dataset file,Exit,Root Crop Specimens
Export coded crop datasets,Export deck version codebook,Entry,Root Crop Descriptor Decks
Export coded crop datasets,Export deck version codebook,Read,Root Crop Descriptor Decks
Export coded crop datasets,Export deck version codebook,Exit,Root Crop Descriptor Decks
Export coded crop datasets: Encode numeric research codes,Map traits to numeric codes,Entry,Root Crop Specimens
Export coded crop datasets: Encode numeric research codes,Map traits to numeric codes,Read,Root Crop Specimens
Export coded crop datasets: Encode numeric research codes,Map traits to numeric codes,Read,Root Crop Descriptor Decks
Export coded crop datasets: Encode numeric research codes,Map traits to numeric codes,Exit,Root Crop Specimens
Sync specimens and manage consent,Queue opted-in specimens,Entry,Sharing Consents
Sync specimens and manage consent,Queue opted-in specimens,Write,Sharing Consents
Sync specimens and manage consent,Queue opted-in specimens,Write,Root Crop Specimens
Sync specimens and manage consent,Queue opted-in specimens,Exit,Root Crop Specimens
Sync specimens and manage consent,Upsert opted-in sync batch,Entry,Root Crop Specimens
Sync specimens and manage consent,Upsert opted-in sync batch,Read,User Accounts
Sync specimens and manage consent,Upsert opted-in sync batch,Read,Field Sessions
Sync specimens and manage consent,Upsert opted-in sync batch,Write,Field Sessions
Sync specimens and manage consent,Upsert opted-in sync batch,Write,Root Crop Specimens
Sync specimens and manage consent,Upsert opted-in sync batch,Write,Sharing Consents
Sync specimens and manage consent,Upsert opted-in sync batch,Exit,Root Crop Specimens
Sync specimens and manage consent,View active sharing consents,Entry,Sharing Consents
Sync specimens and manage consent,View active sharing consents,Read,Sharing Consents
Sync specimens and manage consent,View active sharing consents,Read,Root Crop Specimens
Sync specimens and manage consent,View active sharing consents,Exit,Sharing Consents
Sync specimens and manage consent: Generalize coordinates to coarse zone,Resolve coarse zone polygon,Entry,Coarse Geographic Zones
Sync specimens and manage consent: Generalize coordinates to coarse zone,Resolve coarse zone polygon,Read,Coarse Geographic Zones
Sync specimens and manage consent: Generalize coordinates to coarse zone,Resolve coarse zone polygon,Write,Root Crop Specimens
Sync specimens and manage consent: Generalize coordinates to coarse zone,Resolve coarse zone polygon,Exit,Coarse Geographic Zones
Sync specimens and manage consent: Withdraw sharing consent,Revoke sharing consent,Entry,Sharing Consents
Sync specimens and manage consent: Withdraw sharing consent,Revoke sharing consent,Read,Sharing Consents
Sync specimens and manage consent: Withdraw sharing consent,Revoke sharing consent,Write,Sharing Consents
Sync specimens and manage consent: Withdraw sharing consent,Revoke sharing consent,Write,Root Crop Specimens
Sync specimens and manage consent: Withdraw sharing consent,Revoke sharing consent,Exit,Sharing Consents
Explore community samples and summaries,Filter anonymized samples,Entry,Root Crop Specimens
Explore community samples and summaries,Filter anonymized samples,Read,Root Crop Specimens
Explore community samples and summaries,Filter anonymized samples,Read,Root Crop Descriptor Decks
Explore community samples and summaries,Filter anonymized samples,Read,Coarse Geographic Zones
Explore community samples and summaries,Filter anonymized samples,Exit,Root Crop Specimens
Explore community samples and summaries,View anonymized sample detail,Entry,Root Crop Specimens
Explore community samples and summaries,View anonymized sample detail,Read,Root Crop Specimens
Explore community samples and summaries,View anonymized sample detail,Read,Root Crop Descriptor Decks
Explore community samples and summaries,View anonymized sample detail,Exit,Root Crop Specimens
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Entry,Root Crop Specimens
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Read,Privacy Disclosures and Governance Settings
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Read,Root Crop Specimens
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Read,Root Crop Descriptor Decks
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Read,Coarse Geographic Zones
Explore community samples and summaries: View threshold-gated regional summaries,Query regional trait summaries,Exit,Root Crop Specimens
Moderate flagged community samples,View moderation queue,Entry,Sample Flags and Guideline Hits
Moderate flagged community samples,View moderation queue,Read,Sample Flags and Guideline Hits
Moderate flagged community samples,View moderation queue,Read,Root Crop Specimens
Moderate flagged community samples,View moderation queue,Exit,Sample Flags and Guideline Hits
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Entry,Sample Flags and Guideline Hits
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Read,Root Crop Specimens
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Read,Privacy Disclosures and Governance Settings
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Write,Sample Flags and Guideline Hits
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Write,Root Crop Specimens
Moderate flagged community samples: Flag inaccurate public sample,Submit community guideline flag,Exit,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Entry,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Read,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Write,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Write,Root Crop Specimens
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Write,User Accounts
Moderate flagged community samples: Review auto-hidden samples,Uphold flag and confirm hit,Exit,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Restore hidden sample,Entry,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Restore hidden sample,Read,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Restore hidden sample,Write,Sample Flags and Guideline Hits
Moderate flagged community samples: Review auto-hidden samples,Restore hidden sample,Write,Root Crop Specimens
Moderate flagged community samples: Review auto-hidden samples,Restore hidden sample,Exit,Sample Flags and Guideline Hits
Manage institutional workspaces and governance,View governance dashboard,Entry,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance,View governance dashboard,Read,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance,View governance dashboard,Read,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance,View governance dashboard,Exit,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Maintain institutional workspace,Entry,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Maintain institutional workspace,Write,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Maintain institutional workspace,Exit,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Record station onboarding setup,Entry,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Record station onboarding setup,Read,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Record station onboarding setup,Write,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Record station onboarding setup,Exit,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Update subscription status,Entry,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Update subscription status,Read,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Update subscription status,Write,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: Manage workspaces and subscriptions,Update subscription status,Exit,Institutional Workspaces and Subscriptions
Manage institutional workspaces and governance: View privacy disclosures and schedules,View public privacy portal,Entry,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: View privacy disclosures and schedules,View public privacy portal,Read,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: View privacy disclosures and schedules,View public privacy portal,Exit,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Publish privacy disclosure,Entry,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Publish privacy disclosure,Write,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Publish privacy disclosure,Exit,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Update retention settings,Entry,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Update retention settings,Read,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Update retention settings,Write,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Update retention settings,Exit,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Configure system backups,Entry,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Configure system backups,Write,Privacy Disclosures and Governance Settings
Manage institutional workspaces and governance: Configure retention and backups,Configure system backups,Exit,Privacy Disclosures and Governance Settings
```
