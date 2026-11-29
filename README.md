# AdHub frontend (Phase 1) - multi-page static site

Pages: index, login, register, dashboard, watch, offerwalls, surveys, wallet, withdraw, transactions, referrals, leaderboard, notifications, profile, help, settings.
Admin (read-only, unlinked): admin-login, admin, admin-users, admin-ads, admin-payouts, admin-finance, admin-settings.
Business (unlinked): business-login, business, business-new, business-payments, business-contact.
Shared: style.css, app.js. Deploy: push to GitHub, Render Static Site, publish directory `.`

## Before going live
- app.js: `CONFIG.DEMO` is true (any admin/business login works, sample data, demo session flag). Set false and wire Supabase Auth.
- Fill CONFIG.SUPABASE_URL / SUPABASE_ANON_KEY (anon key only). Never put service-role, EcoCash or PayPal keys in these files.
- Search app.js for TODO / demo for every backend hook.

## Backend rules
- 80% user / 20% owner split, server-side only.
- No limit on ads watched. Ad availability depends on providers. Still rate-limit ad starts server-side (cooldown) to stop bots.
- Minimum withdrawal: EcoCash $3.00, PayPal $5.00. Automatic payouts, no admin approval: pending hold, duplicate/fraud checks, reserve balance first, withdrawal id as EcoCash externalReference.
- Admin is read-only (read-only DB role).
