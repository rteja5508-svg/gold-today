# Gold Today

Today's gold rate, the 3 shops in your city with the lowest making charges this week, and what to say at the counter. Free web app, works on any phone.

## Publish (GitHub website, no tools needed)
1. github.com/new → name `gold-today` → Public → Create.
2. "uploading an existing file" → drag ALL files from this folder → Commit.
3. Settings → Pages → Branch `main`, folder `/ (root)` → Save.
4. Live in ~1 minute at https://rteja5508-svg.github.io/gold-today/

## Turn on "Top 3 shops" (free, 10 minutes, once)
1. supabase.com → sign in with GitHub → New project (any name, region Mumbai, save the password).
2. SQL Editor → New query → paste all of `supabase-setup.sql` → Run.
3. Project Settings → API → copy **Project URL** and the **anon public** key.
4. On GitHub open `config.js` → pencil icon → paste them into SUPABASE_URL and SUPABASE_ANON_KEY → Commit.
The anon key is meant to be public: visitors can only add quotes and read the top-3 summary.

## Change numbers
`config.js`: import duty %, usual making-charge ranges per item.

## How the numbers work
- Rate: international gold price (free feed, updated daily) ÷ 31.1035 g × (1 + import duty). 22K = 91.6%, 18K = 75%. Before 3% GST.
- Fair price: weight × (shop rate, capped at today's estimate + 1%) + usual making for the item + stones, + 3% GST.
- Top 3: lowest median making % (making + wastage) reported in that city in the last 7 days.
