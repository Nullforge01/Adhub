# Connect login (Email + password, Google)

Keys needed:
| Where it goes | What |
|---|---|
| app.js (CONFIG) | Supabase Project URL + anon public key. These two only. |
| Supabase dashboard > Auth > Providers > Google | Google OAuth Client ID + Client Secret |
| Supabase dashboard > Auth > SMTP | Email service SMTP host, port, username, password, sender email |

Never put the service_role key, Google client secret, SMTP password, EcoCash or PayPal keys in this site's files.

1. supabase.com > New project. Settings > API: copy Project URL and anon public key.
2. SQL Editor: run supabase/01_auth_profiles.sql.
3. Auth > URL Configuration: Site URL = your Render URL. Redirect URLs: https://YOUR-SITE/dashboard.html and https://YOUR-SITE/reset.html
4. Auth > Providers > Email: keep "Confirm email" ON.
5. Auth > SMTP: add your own SMTP (Resend, Brevo, etc).
6. Auth > Providers > Google: create a Web OAuth client in Google Cloud; add the redirect URI shown in Supabase (https://<ref>.supabase.co/auth/v1/callback); paste Client ID + Secret into Supabase.
7. app.js: set CONFIG.SUPABASE_URL and CONFIG.SUPABASE_ANON_KEY.
