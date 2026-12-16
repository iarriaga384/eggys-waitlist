# Eggy's host waitlist

Phone-first waitlist for the host walking the line outside. One static page, no build step, hosted on GitHub Pages.

- `index.html` – the app. Saves to the phone first (works offline), syncs to Supabase when `config.js` is filled in, with live updates between devices.
- `config.js` – Supabase project URL and anon key (public by design; access is limited by row level security).
- `setup.sql` – run once in the Supabase SQL Editor to create the `parties` table, policies and realtime.
- supabase-js 2.120.0 loads from jsDelivr (pinned).

Data: table `public.parties`, one row per party, `day` = local date `YYYY-MM-DD`, times in ms since epoch.
"Copy today as JSON" / "Download JSON" export the cleaned format the master dashboard will read.
