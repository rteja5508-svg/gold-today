// Gold Today settings. Edit this file on GitHub (pencil icon) — no other file needs changes.
window.GOLD_TODAY = {
  // Supabase (free): turns on "Top 3 shops this week" and "Share your quote".
  // Leave both empty and the app still works (rate + negotiation), without the shop ranking.
  SUPABASE_URL: "https://ytsdpookotzwttfyqedf.supabase.co",
  SUPABASE_ANON_KEY: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl0c2Rwb29rb3R6d3R0ZnlxZWRmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTU4MzI5NDYsImV4cCI6MjExMTQwODk0Nn0.S9IA9W3USYxxG2cfPR2kNCEvUrQXvlolhjNGw8zmt1Q",  // public by design: can only add quotes and read the top-3 summary

  // Google Places key (restricted to this website): turns on "Best-rated jewellers".
  // Empty = the buttons open a Google Maps search instead (free, always works).
  GOOGLE_PLACES_KEY: "AIzaSyBLzCvRhIZCPeBt65x8QQRaOyzCmogU-pY",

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
