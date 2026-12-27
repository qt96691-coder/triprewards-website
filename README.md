# TripAdvisor Rewards — Independent Rewards Platform

An independent community rewards concept. It is **not affiliated with, endorsed by, sponsored by, or operated by Tripadvisor, Inc.**

## Hosting

The static website is deployed directly from this repository to GitHub Pages using GitHub Actions. Expected URL:

`https://qt96691-coder.github.io/triprewards-website/`

In GitHub, open **Settings → Pages** and set **Build and deployment → Source** to **GitHub Actions**. The workflow deploys on every push to `main`.

## Backend setup (Supabase)

GitHub Pages is static hosting; it cannot run a database or server-side functions. Supabase provides authentication and PostgreSQL.

1. Connect/create a Supabase project.
2. The connected production database is already provisioned. **Do not run `supabase/schema.sql` as a fresh-project bootstrap**: it is a partial historical snapshot, not the complete current schema. The latest admin-permissions fix is recorded in `supabase/migrations/20261226095616_secure_admin_reward_actions_and_index_referrals.sql`. A full fresh-project schema export is not included in this repository yet.
3. Set the Project URL and anon/publishable key in the root `supabase-config.js` file.
4. In Supabase Authentication settings, add `https://qt96691-coder.github.io` to allowed site URLs and `https://qt96691-coder.github.io/triprewards-website/` to redirect URLs.
5. Register the initial administrator using the admin email configured in `supabase/schema.sql`. Confirm the email before signing in.

Only the Supabase anon/publishable key belongs in the browser. **Never expose the service_role key.**

## Membership levels

Levels are based on the member's count of approved place reviews:
- Silver: 0–30 approved reviews
- Gold: 31–49 approved reviews
- Platinum: 50–79 approved reviews
- Diamond: 80+ approved reviews

Pending or rejected reviews do not count. Points are programme units, not cash; any displayed dollar equivalent is informational only and does not promise a payout.

## Security

The Supabase schema enables row-level security. Members can read only their own profile and ledger. Administrator point adjustments use a database function that checks the admin role, validates the reason, prevents negative balances, and records an audit entry. The admin dashboard lists member accounts and supports audited point adjustments. Do not give anyone your password or service_role key.
