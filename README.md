# WedPlan — Our Wedding Savings (Phase 1)

A minimalist, mobile-first wedding savings tracker.

## Included
- Dashboard with goal, current balance, progress, wedding countdown and monthly target.
- Savings deposits and withdrawals, edit/delete, search, filters, sorting and running balances.
- Initial savings kept separate from deposits.
- Monthly savings history.
- Milestone messages at 10%, 25%, 50%, 75%, 90% and 100%.
- Romantic welcome popups, built-in messages and custom messages.
- Couple details and savings settings.
- JSON backup and restore.
- Future modules visible but locked with a Coming Soon modal.
- IndexedDB local persistence and PWA shell.

## Run / deploy
Serve with a local static server (for example `python -m http.server 8000`) and visit localhost:8000. To deploy, upload the contents of this folder to the repository root and enable GitHub Pages at Settings → Pages → Deploy from a branch → main → /(root).

## Data persistence
Data is stored in IndexedDB on the current browser/device. It persists across normal browser restarts, but it is not shared between different devices. Use Settings → Backup & restore to export JSON regularly.

## Supabase preparation
`database/supabase-schema.sql` provides the initial shared-workspace schema and RLS policies. **This release does not yet implement Supabase authentication or cloud synchronization.** The cloud setup button explains this limitation. Do not rely on cross-device shared records until a later release implements and tests login, bidirectional sync, conflict handling and realtime refresh.

## Calculation rules
Current balance = initial savings + deposits − withdrawals. Initial savings are not counted as deposits. Negative or zero transactions are rejected. Values are rounded to two decimal places.
