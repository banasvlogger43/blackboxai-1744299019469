# રણસફર (RanSafar)

**રણની રાત, ઉત્તર ગુજરાતની મહેમાનગતિ** — tourism marketplace demo for the planned desert-themed zoo and night safari at Juna Deesa, Banaskantha (CZA approved, Aug 2026).

- `index.html` — full working demo: header, hero search, safari facts (with sources), marketplace with booking, North Gujarat places, business roadmap, vendor registration, admin dashboard, app section, footer. Opened outside Claude it runs in offline demo mode (sample listings, forms do not save).
- `supabase/schema.sql` — database for the real site (Supabase free tier): vendors, listings, bookings, places, profiles, with row-level security.
- `PROMPT.md` — full build prompt for the production version (Next.js + Supabase).

## Free hosting
GitHub Pages: Settings → Pages → Deploy from branch → choose this branch, folder `/` → open `/ransafar/`.
