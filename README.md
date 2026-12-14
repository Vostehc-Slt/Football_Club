# ⚽ Apex FC — Pride and Glory

A responsive football-club website with Home, Squad, Fixtures, Results and Membership pages.

## Pages
- `index.html` — club homepage
- `Squad.html` — first-team roster, position filter and lineup builder
- `player.html?name=...` — player profile (opened from Squad)
- `Fixtures.html` — upcoming fixtures
- `results.html` — recent results
- `Membership.html` — membership interest registration

## Run locally
This is a static website. Open the repository in VS Code and use the Live Server extension, or run any static HTTP server from the repository root. You can also open `index.html` directly for a basic preview.

The optional Express server (`npm start`) is a separate legacy JSON-file demo. Its `db.json` storage is local and is **not suitable for production/serverless deployment**. The public membership form writes directly to Supabase instead.

## Membership setup (required)
1. Open the Supabase project configured in `script.js`.
2. Open **SQL Editor** and run `supabase/schema.sql`.
3. Confirm the project allows the publishable/anon client key to insert into `public.memberships` under the included Row Level Security policy.
4. Submit a test registration using a real email address you control.

The browser key in `script.js` is a Supabase publishable key and is intended for client-side use. Never put a Supabase `service_role` key in browser code or commit it to GitHub.

## Validation
Run `npm test` to check JavaScript syntax for the Express server and browser script. This does not replace browser testing or a live Supabase submission test.

## Deployment
The static pages can be deployed to a static host (for example, Vercel) with the repository root as the output directory. Do not deploy the JSON-file Express membership API as a serverless persistence solution.

Apex FC — One club. One city. One ambition. ⚽
