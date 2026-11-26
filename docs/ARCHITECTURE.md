# Director: architecture proposal (for approval)

Status: draft, no code written yet. Source: `Director-build-prompt.md` and the design files in `Director-designs.zip`.

## 1. What changes from the original build prompt

| Area | Original prompt | This proposal |
|---|---|---|
| Client | Leptos + Tauri 2 | **Flutter**, one codebase |
| First platform | Android first | **Windows first**, Android next, iOS later |
| Backend | Axum + PostgreSQL + SQLx | **Unchanged** (see 1.1) |
| Shortcut hints | ⌘K | **Ctrl+K** on Windows, ⌘K only if a Mac build is ever added |
| Layout | Desktop screens, then mobile | Desktop shell first, with the mobile layout (`5-pocket`) built on the same widgets and tokens so Android is a layout change, not a rewrite |

### 1.1 Why the backend stays
M-PESA Daraja sends payment confirmations to a public HTTPS URL. A Windows app on someone's desk cannot receive those. So a small hosted server is required regardless of the client. Keeping it in Rust (Axum, Postgres, SQLx) matches your original plan, runs on one Linux host, and keeps running costs low.

### 1.2 Client stack
- Flutter stable, Dart 3, target `windows` now, `android` later
- State: Riverpod. Routing: go_router
- Local store for offline entry: Drift (SQLite), with an outbox table that syncs to the server
- HTTP: Dio. Secure storage for tokens: flutter_secure_storage
- Charts: fl_chart. Windows window handling: window_manager
- Inter font bundled as an asset (works offline, no Google Fonts call)
- IDs: UUIDv7 generated on the client so offline entries never collide

## 2. Design tokens (defined once, never hard-coded in widgets)

Dark theme, from the design files:

| Token | Value | Token | Value |
|---|---|---|---|
| bg | `#0a0b0e` | success | `#4cc38a` |
| sidebar | `#0c0d11` | warning | `#f5b04c` |
| card | `#101116` | danger | `#ef6a6a` |
| border | `#1c1d24` | accent | `#7c83ff` |
| text | `#e8e8ec` | radius.card | 10 |
| muted | `#8b909a` | font | Inter 13, letter-spacing about -0.005em |

The light theme uses the same token names with new values, checked for 4.5:1 text contrast. Implemented as a Flutter `ThemeExtension` so widgets read `context.tokens.card` and never a hex value.

## 3. Data model

Conventions: every business table has `business_id` and, where it makes sense, `branch_id`. Primary keys are UUIDv7. Money is stored as integer minor units (`amount_minor`, KES cents) plus `currency` (default `KES`). All rows have `created_at`, `updated_at`, `deleted_at` (soft delete), and `created_by`.

**Tenancy and people**
- `businesses`: name, type (agrovet, agency, other), timezone, currency
- `branches`: business_id, name
- `users`: phone, email, name
- `memberships`: user_id, business_id, role (`owner` | `manager` | `staff`), branch scope (list of branch ids, or all)
- `login_codes`: user_id, code_hash, channel, expires_at, attempts
- `devices`: user_id, platform (`windows` | `android`), push token, last_seen
- `consents`: user_id, purpose, granted_at, withdrawn_at (Data Protection Act)

**Money**
- `transactions`: the single normalised record for everything
  - `kind`: `sale` | `expense` | `customer_payment` | `supplier_payment` | `transfer`
  - `direction`: `in` | `out`
  - `source`: `mpesa` | `cash` | `manual` | `import`
  - `status`: `logged` | `pending_approval` | `matched` | `unmatched` | `rejected`
  - `amount_minor`, `occurred_at`, `description`, `staff_user_id`, `customer_id?`, `sale_id?`, `mpesa_trans_id?`, `client_id` (offline id)
  - Unique on `(business_id, mpesa_trans_id)` so a duplicate callback can never create a second row
- `sales`: customer_id?, staff_user_id, total_minor, payment_mode (`cash` | `mpesa` | `credit`)
- `sale_items`: sale_id, product_id, qty, unit_price_minor
- `receivables`: customer_id, sale_id?, amount_minor, balance_minor, due_date (this is what "Owed to you" and Debtors read)
- `receivable_payments`: receivable_id, transaction_id, amount_minor
- `reminders`: customer_id, channel, sent_at, sent_by
- `cash_counts`: branch_id, counted_minor, expected_minor, counted_by (feeds "till is KES 6,200 below recorded sales")
- `day_closings`: branch_id, date, opening_minor, closing_minor (feeds Opening balance and Expected closing)

**M-PESA**
- `mpesa_accounts`: business_id, branch_id, shortcode, kind (`till` | `paybill`), encrypted consumer key and secret, registered URLs, status
- `mpesa_callbacks`: raw payload, `trans_id`, received_at, processed_at, result. Written first, processed after, so nothing is lost if matching fails
- Matching rules live in code: phone number match to a customer, then reference match, otherwise the transaction stays `unmatched`

**Stock**
- `products`: name, sku, unit, cost_minor, price_minor
- `stock_levels`: product_id, branch_id, qty, reorder_at (status Healthy/Low/Out is derived, not stored)
- `stock_movements`: product_id, branch_id, qty_delta, reason (`sale` | `purchase` | `adjustment` | `count`), ref_id

**Customers, tasks, team**
- `customers`: name, phone (stored in full, masked in UI and logs), notes
- `tasks`: title, status (`todo` | `in_progress` | `done`), due_date, branch_id?, linked_entity?
- `task_assignees`: task_id, user_id
- `daily_submissions`: user_id, branch_id, date, submitted_at (feeds "Submitted 5:42 pm" and "Not yet")

**Reports and summary**
- `report_definitions`: key, name, description (the six reports in the design)
- `report_schedules`: definition_id, cron or rule, recipients, channel
- `summary_settings`: send_time (default 18:30), recipients, channel (WhatsApp, SMS fallback), included sections, only_if rule
- `summary_deliveries`: date, recipient, channel, status, provider_message_id
- `import_jobs`: source file, mapping, rows ok, rows failed, errors

**Safety**
- `audit_log`: actor, action, entity, entity_id, before (json), after (json), at. Written for every edit or delete of a financial record
- Row-level rule in every query: `business_id` from the session, plus branch scope for managers and staff

## 4. API list (REST, JSON, versioned under `/v1`)

| Area | Endpoints |
|---|---|
| Auth | `POST /auth/request-code`, `POST /auth/verify-code`, `POST /auth/refresh`, `POST /auth/logout` |
| Business | `GET/PATCH /business`, `GET/POST/PATCH /branches`, `GET/POST/PATCH /members`, `POST /members/invite` |
| Dashboard | `GET /today?branch=`, `GET /cashflow?days=14&branch=`, `GET /attention` |
| Cash | `GET /cash/summary?date=`, `GET /transactions?filters`, `POST /transactions`, `PATCH /transactions/:id`, `DELETE /transactions/:id`, `POST /transactions/:id/approve`, `POST /transactions/:id/match`, `POST /cash-counts` |
| Sales | `GET /sales/summary`, `GET /sales`, `POST /sales`, `GET /sales/top-products`, `GET /sales/by-staff` |
| Debtors | `GET /debtors`, `GET /customers/:id/ledger`, `POST /customers/:id/remind`, `POST /receivables/:id/payments` |
| Customers | `GET/POST/PATCH /customers` |
| Stock | `GET /stock`, `POST /stock/movements`, `GET/POST/PATCH /products`, `PATCH /stock/:id/reorder-level` |
| Tasks | `GET/POST/PATCH/DELETE /tasks` |
| Team | `GET /team/today`, `POST /daily-submissions` |
| M-PESA | `POST /mpesa/accounts`, `POST /mpesa/accounts/:id/register-urls`, `POST /mpesa/c2b/validation/:token`, `POST /mpesa/c2b/confirmation/:token`, `GET /mpesa/unmatched` |
| Import | `POST /imports` (upload), `GET /imports/:id`, `POST /imports/:id/commit` |
| Reports | `GET /reports`, `GET /reports/:key?range=&branch=`, `GET/PUT /reports/:key/schedule`, `GET /reports/:key/export?format=pdf\|xlsx` |
| Summary | `GET/PUT /summary/settings`, `GET /summary/preview`, `POST /summary/send-test` |
| Sync | `POST /sync/push` (batch of offline entries by `client_id`), `GET /sync/pull?since=` |
| Privacy | `GET /me/export`, `POST /me/delete-request`, `GET/POST /consents` |

The two M-PESA callback URLs carry a per-account secret token in the path, are the only unauthenticated routes, and always return a success response to Safaricom after writing the raw callback.

## 5. Folder structure

```
Director/
├─ README.md
├─ docs/                    architecture, decisions, API spec (OpenAPI)
├─ design/                  the HTML reference screens, untouched
├─ backend/                 Rust, added in slice 1
│  ├─ Cargo.toml
│  ├─ migrations/           SQLx migrations, checked in
│  └─ src/
│     ├─ main.rs
│     ├─ config.rs
│     ├─ auth/  tenancy/  audit/
│     ├─ modules/           transactions, sales, debtors, stock, tasks,
│     │                     team, mpesa, imports, reports, summary, sync
│     └─ jobs/              mpesa processing, daily summary, reminders
└─ app/                     Flutter
   ├─ pubspec.yaml
   ├─ assets/fonts/         Inter
   ├─ windows/              runner, icon, installer config
   ├─ android/              generated later
   ├─ test/                 unit, widget, golden tests per screen
   └─ lib/
      ├─ main.dart
      ├─ app.dart           MaterialApp.router, theme, shortcuts
      ├─ core/
      │  ├─ theme/          tokens.dart, dark.dart, light.dart
      │  ├─ router/         routes, auth guard
      │  ├─ network/        Dio client, interceptors, error mapping
      │  ├─ db/             Drift database, outbox, sync engine
      │  ├─ auth/           session, secure storage
      │  └─ util/           money.dart, dates.dart, phone_mask.dart
      ├─ shared/widgets/    app_shell, sidebar, top_bar, kpi_card, status_chip,
      │                     data_table, level_bar, avatar, command_palette
      └─ features/
         ├─ auth/  onboarding/
         ├─ today/  cash/  sales/  debtors/  stock/
         ├─ tasks/  team/  reports/  daily_summary/
         └─ quick_add/      sale, expense, payment, stock forms
            (each feature: data/ domain/ presentation/)
```

Responsive rule: `app_shell` shows the 232px sidebar on wide windows and the bottom-bar "pocket" layout on narrow ones, so Windows and Android share every screen.

## 6. Build order (vertical slices, still about 24 weeks to narrow beta)

1. Repo, design tokens, app shell, sidebar, auth screens (Windows). Backend skeleton, migrations, OTP login
2. Manual sale and expense entry, Cash and Today screens with live data
3. M-PESA C2B ingestion, idempotency, matching, Unmatched queue
4. Debtors, Stock, Tasks, Team
5. CSV/Excel import, Reports, Daily summary (WhatsApp with SMS fallback)
6. Offline queue and sync polish, Windows installer, Android build, pilot with three businesses

## 7. Decisions I need from you

1. Approve the stack in section 1 (Flutter client, Rust backend unchanged).
2. Pilot business type for the first seed data and wording: agrovet (as in the designs) or an agency like yours.
3. Hosting: one Linux VPS in Kenya or in a nearby region (affects the data-residency check).
4. Windows distribution: installer file you send to owners (simplest) or Microsoft Store later.
