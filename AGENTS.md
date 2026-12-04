# JARVIS project guidance

## Product
- JARVIS is a Brazilian Portuguese personal-finance web app installed from Safari on iPhone.
- The live site is https://candid-semifreddo-452d9f.netlify.app/jarvis.html.
- Android is not a current target.

## App and data
- Deployable site source is in `jarvis-mobile-site/`.
- Authentication and per-user data storage use Supabase. Preserve row-level security and never expose a `service_role` key in browser code.
- The app records entries, expenses, fixed costs, credit cards and purchases, and investment projections. It does not connect to bank accounts or import transactions.
- Keep the seven-day inactivity sign-in behavior unless the user asks to change it.

## Publishing
- `jarvis-mobile-pwa.zip` is the current Netlify upload package; its website files are stored at the ZIP root.
- When static app files change, rebuild the ZIP from the contents of `jarvis-mobile-site/` and increment the cache name in `service-worker.js` so installed iPhones can refresh.
- Keep Supabase configuration limited to its public URL and publishable/anon key. Never put passwords or service-role keys in the site.

## Current interface decisions
- The month balance is centered directly below the monthly summary heading.
- Mobile navigation labels are enlarged.
- The JARVIS mark is centered, enlarged and spaced below the iOS status-bar blur.
