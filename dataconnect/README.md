# Firebase backend (Data Connect + Auth + Functions)

The app's backend is hosted on Firebase:

- **Firebase Data Connect**: a PostgreSQL database (Cloud SQL) that you
  define in GraphQL and that the app reaches through generated, typed Dart code.
- **Firebase Auth**: email/password for owners, maids and staff using the
  admin panel (no email verification).
- **Cloud Functions**: Data Connect mutation triggers send FCM notifications
  to the assigned maid's devices when an owner assigns a task.

```
dataconnect/
  dataconnect.yaml        Service config: region, Cloud SQL instance
  schema/schema.gql       All 25 tables + enums (becomes the Postgres schema)
  connector/
    connector.yaml        Generates the Dart app SDK and Node admin SDK
    queries.gql           Every read the app can do, with its access rule
    mutations.gql         Every write the app can do, with its access rule
  seed_data.gql           Starter trilingual task library (run manually)
functions/
  src/index.js            Sends task-assignment push notifications
  generated/              Generated Node admin SDK for the function
```

## How access control works

Clients can only run the named operations in `connector/`, not arbitrary
queries. Each operation is its own access rule:

- `@auth(level: USER)` means only a signed-in user can call it.
- `where` filters built on `auth.uid` limit rows to the caller's own
  household. For example, `HouseholdMembers` returns nothing unless the
  caller is an active member of that household.
- Owner-only writes (`SaveContract`, `AddHouseholdMember`, …) are
  `@transaction`s. Their first step is a `@check` that the caller owns the
  household, so the write never happens if the check fails.
- `AvailableMaids` lists registered maid profiles only when they have no
  contract or pending contract offer (`endDate` is null) in any household.
  It returns the same limited profile details as the email lookup and never
  returns email addresses. Adding a listed maid and accepting an invite both
  recheck that no other current contract or offer exists.
- Every `User` row has an `accountType`: `owner`, `maid` or `admin`. Admin
  operations first `@check` that the caller's row is an `admin`, so a signed-in
  owner or maid calling one gets "Admins only". `CreateMyProfile` refuses
  `admin`, so nobody can sign themselves up as one.

Attendance supports leave requests (including half days), check-in/check-out,
and recorded overtime. Payroll supports dated salary-payment schedules,
marking payments paid, and advance requests with owner approval. Approving an
advance creates its advance and ledger records in one transaction. The owner
sees an in-app reminder on the Pay tab when a scheduled payment is due the
following day; reminders are surfaced while using the app and do not require
push-notification delivery.

Mobile devices register tokens in `UserDeviceToken` after the signed-in user
profile is loaded. Token refreshes replace stale tokens, and the app removes
the current device's tokens before signing out. The `AssignDailyTask` and
`AddDailyTask` Data Connect triggers load the task's current assignee and send
the notification only to that user's registered devices. Notifications include
the task title, household, due date, priority, and estimated duration when set,
plus task ID metadata for app routing. Unregistered tokens are removed.
`AddDailyTask` notifies only when the mutation includes an assignee;
`AssignDailyTask` handles later assignments and reassignments. Cloud Function
logs report trigger skips, missing tokens, send message IDs, and send or token
cleanup errors. Token values are never returned by client-accessible queries.

Chat threads are one-per-owner/maid pair and may be created only for an active
accepted household relationship. Only the two participants can list a thread's
messages or send to it. The app keeps a live Data Connect subscription open
while a chat is visible and filters messages older than seven days; the
`cleanupExpiredChatMessages` scheduled Function permanently deletes those rows
daily. Deploy the Data Connect schema/connector and Cloud Functions to enable
chat on a Firebase project.

Adding a feature means adding an operation to `connector/` and then
regenerating the SDK (see below).

## Local development (no cloud project needed)

From the repo root:

```bash
firebase emulators:start
```

This runs the Auth, Data Connect, and Cloud Functions emulators. The UI is at
http://localhost:4000, where you can see the accounts that have signed up.
Load the starter tasks by opening `seed_data.gql` in VS Code
(Firebase Data Connect extension) and clicking **Run (local)**.

Then run the app with `USE_EMULATORS` set (see `app/README.md`).

## After changing the schema or operations

```bash
firebase dataconnect:sdk:generate
```

This validates everything and rewrites the generated Dart and Node SDKs.
Never edit generated code by hand. The VS Code extension also regenerates
automatically on save while the emulator is running.

## Deploying to the real project (`sahakara-f78dd`)

1. **Blaze plan.** Data Connect runs on Cloud SQL, which needs billing
   enabled (Firebase console → Upgrade). New projects get a free Cloud SQL
   trial.
2. **Enable Auth providers.** In Firebase console → Authentication → Sign-in
   method, turn on **Email/Password**.
3. **Deploy the schema, connector, and task notification functions:**

   ```bash
   firebase deploy --only dataconnect,functions
   ```

   The first deploy creates the Cloud SQL instance and database named in
   `dataconnect.yaml` (region `asia-southeast1`) and migrates the schema.
   Cloud Functions and Cloud SQL require billing enabled. Firebase Cloud
   Messaging must also be configured for each target platform, including APNs
   credentials for iOS.
4. **Seed** by opening `seed_data.gql` and clicking **Run (production)**.

## Creating an admin (admin panel) account

The admin panel is for your own team, not a household. An admin is a normal
email/password login whose `User` row has `accountType = admin`. That can't
be chosen when signing up in the app, only set in the database.

1. Create the login: Firebase console → Authentication → Users → **Add
   user**, with an email and password. (In the emulator: the Auth tab at
   http://localhost:4000.)
2. Give it the admin role, from the repo root:

   ```bash
   firebase dataconnect:sql:shell
   ```

   ```sql
   -- A new admin (no user row yet). The first admin-panel sign-in links it.
   insert into "user" (email, name, account_type, created_at)
   values ('admin@example.com', 'Admin', 'admin', now());

   -- Or promote an account that already has a row:
   update "user" set account_type = 'admin' where email = 'admin@example.com';
   ```

   Use the email in lower case, the way Firebase Auth stores it.
3. Sign in to the admin panel (`flutter run -d chrome`) with that email and
   password.

## Design rules (keep following these)

- **Ledger rows are append-only.** No operation updates or deletes a
  `LedgerEntry`. Fix mistakes with a new `correction` entry so payment
  history stays trustworthy.
- **Contracts don't get edited for a raise.** `SaveContract` sets `endDate`
  on the old contract and inserts a new one, so past months still calculate
  at the old rate.
- **Contract duration is stored in months.** A null `durationMonths` means
  ongoing; fixed terms begin when the member accepts an invite.
- **Everything hangs off `HouseholdMember`, not `User`,** for tasks,
  attendance and pay. That's what lets one maid work across several
  households (Phase 3).
