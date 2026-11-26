# Build prompt: Director

You are a senior full-stack engineer and product designer. Build **Director**, a business visibility app for small businesses in Kenya. The owner opens it (or reads a WhatsApp summary) and instantly knows: how much cash came in and went out, who owes them, what stock is low, what staff did today, and what needs their attention.

## Users
- **Owner/director**: wants answers in seconds, mostly on a phone. Not an accountant.
- **Staff** (cashier, attendant): enter sales and expenses in under 20 seconds.
- Start with one pilot business type (an agency or agrovet-style shop), then generalise.

## How data gets in (three lanes, one normalised store)
1. **M-PESA (first integration)**: Safaricom Daraja C2B. Register validation and confirmation URLs for the business's till or paybill. Store every confirmation as a transaction. Use `TransID` as the idempotency key so a payment is never recorded twice. Auto-match payments to customers/sales where possible, and flag the rest as **Unmatched**.
2. **Manual entry**: fast forms for sale, expense, customer payment and stock movement. Optional approval for large amounts.
3. **Import**: CSV and Excel for the owner's existing spreadsheet.

All sources become the same few records: transaction, customer, product/stock item, task, user.

## Tech stack
Rust-first, one Linux host, modular monolith, low running cost.
- Backend: Axum, PostgreSQL with SQLx (migrations checked in), background jobs for M-PESA callbacks and daily summaries.
- UI: Leptos, wrapped with Tauri 2 for desktop and mobile (Android first, iOS and PC next).
- Auth: email or phone login with one-time codes, roles (Owner, Manager, Staff), branch-scoped access.
- Offline-tolerant entry on mobile: queue entries locally and sync, with conflict-free ids.
- Multi-tenant from day one: every row carries `business_id` and `branch_id`.

## Screens (match the attached design files exactly)
Files are in `screens/`. Open them in a browser and reproduce them pixel for pixel, then make them responsive.
1. Today (`01-today`): 4 KPI cards, 14-day cash flow chart, branches, needs-attention list, live M-PESA feed, daily entries status.
2. Cash (`02-cash`): opening, in, out, expected closing, transaction list with Matched/Unmatched/Logged/Pending.
3. Sales (`03-sales`): totals, top products, sales by staff.
4. Debtors (`04-debtors`): amounts owed, days late, last reminder, Remind action.
5. Stock (`05-stock`): items with level bars and Healthy/Low/Out status.
6. Tasks (`06-tasks`): grouped In progress / To do / Done with assignees and due dates.
7. Team (`07-team`): staff entries and sales today, missing entries.
8. Reports (`08-reports`): scheduled and on-demand reports.
9. Daily summary (`09-daily-summary`): WhatsApp preview and settings.
Also: a **⌘K command palette** (`concepts/4-command`) for fast entry, and a **mobile layout** based on `concepts/5-pocket` (one big number, attention list, thumb-reach "+ Add" button). Mobile is the primary experience for owners.

## Design system
Premium, quiet, dark-first, Linear-inspired. Inter font, 13px base, tight letter-spacing.
- Background `#0a0b0e`, sidebar `#0c0d11`, cards `#101116` with `1px #1c1d24` borders and 10px radius.
- Text `#e8e8ec`, muted `#8b909a`. Accent `#7c83ff`. Success `#4cc38a`, warning `#f5b04c`, danger `#ef6a6a`.
- Status shown as small coloured chips and dots, never loud banners. Keyboard hints (J/K, Enter, ⌘K) where useful.
- Build a light theme with the same tokens. Meet 4.5:1 text contrast. Touch targets at least 44px on mobile.
- Define all colours and spacing as design tokens once; no hard-coded values in components.

## Daily summary
At a time the owner chooses (default 18:30), send a short message with cash in, cash out, net, and the top things needing attention. Channel: WhatsApp Business API with SMS as fallback. Make it skippable and previewable.

## Security and compliance
- Kenya Data Protection Act: collect only what is needed, record consent, allow export and deletion, and check data-residency and registration requirements before launch.
- Encrypt secrets (Daraja keys) at rest. Never log full phone numbers. Mask them in the UI as in the designs.
- Full audit trail on edits and deletions of financial records.

## Out of scope for the first beta
- KRA eTIMS certification (plan the interface, do not build it yet).
- Reading the phone's SMS inbox. Google Play restricts the SMS permissions, so use Daraja and manual entry instead.
- Accounting, payroll and full CRM. Director shows what is happening; it does not replace those systems.

## Plan and acceptance
Work in vertical slices, narrow beta in about 24 weeks:
1. Auth, business/branch setup, design system and app shell.
2. Manual sale and expense entry, Cash and Today pages.
3. M-PESA C2B ingestion with matching and the Unmatched queue.
4. Debtors, Stock, Tasks, Team.
5. CSV import, Reports, Daily summary.
6. Mobile polish, offline queue, pilot with three businesses.

Done means: a new owner connects a till and sees real money on Today within 10 minutes; a staff member records a sale in under 20 seconds; a duplicate M-PESA callback never creates a second transaction; the owner receives the daily summary on time.

Before writing code, show me the data model, the API list, and the folder structure, and wait for my approval.
