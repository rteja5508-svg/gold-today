// Gold Today settings. Edit this file on GitHub (pencil icon) — no other file needs changes.
window.GOLD_TODAY = {
  // Supabase (free): turns on "Top 3 shops this week" and "Share your quote".
  // Leave both empty and the app still works (rate + negotiation), without the shop ranking.
  SUPABASE_URL: "",       // e.g. "https://abcdxyz.supabase.co"
  SUPABASE_ANON_KEY: "",  // the "anon public" key from Project Settings → API

  // India price = international price + import duty. Change when the Budget changes the duty.
  IMPORT_DUTY_PCT: 6,

  // Usual making charge (making + wastage) as % of the gold value, by item.
  MAKING: {
    coin:     { label: "Coin or bar",                         low: 0,  high: 4,  target: 2 },
    chain:    { label: "Plain chain (machine-made)",          low: 4,  high: 10, target: 6 },
    plain:    { label: "Ring, bangle, earrings (plain)",      low: 8,  high: 14, target: 10 },
    necklace: { label: "Necklace / handmade design",          low: 12, high: 18, target: 14 },
    antique:  { label: "Antique, temple or stone-heavy",      low: 15, high: 25, target: 18 }
  }
};
