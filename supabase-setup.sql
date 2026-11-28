-- Gold Today: run this ONCE in Supabase → SQL Editor → New query → paste → Run.
-- Creates the quotes table and two read functions. Visitors can ADD quotes but can never read,
-- change or delete rows directly; they only see the ranked summary.

create table if not exists public.quotes (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  city        text not null check (char_length(city) between 2 and 40),
  shop        text not null check (char_length(shop) between 2 and 60),
  area        text check (area is null or char_length(area) between 1 and 40),
  item        text not null check (item in ('coin','chain','plain','necklace','antique')),
  purity      text not null check (purity in ('24K','22K','18K')),
  rate_per_g  numeric not null check (rate_per_g between 1000 and 50000),
  making_pct  numeric not null check (making_pct between 0 and 60),
  weight_g    numeric not null check (weight_g > 0 and weight_g < 2000)
);
create index if not exists quotes_city_time on public.quotes (city, created_at desc);

alter table public.quotes enable row level security;
drop policy if exists "anyone can add a quote" on public.quotes;
create policy "anyone can add a quote" on public.quotes for insert to anon with check (true);
revoke select, update, delete on public.quotes from anon, authenticated;
grant insert on public.quotes to anon;

-- Flood guard: at most 30 new quotes per city per 10 minutes.
create or replace function public.quotes_flood_guard() returns trigger language plpgsql security definer set search_path = public as $$
begin
  if (select count(*) from public.quotes where city = new.city and created_at > now() - interval '10 minutes') >= 30 then
    raise exception 'too many quotes, try later';
  end if;
  new.shop := initcap(regexp_replace(trim(new.shop), '\s+', ' ', 'g'));
  new.area := nullif(initcap(regexp_replace(trim(coalesce(new.area, '')), '\s+', ' ', 'g')), '');
  new.created_at := now();
  return new;
end $$;
drop trigger if exists quotes_flood_guard on public.quotes;
create trigger quotes_flood_guard before insert on public.quotes for each row execute function public.quotes_flood_guard();

-- Top 3 shops in a city: lowest median making % over the last 7 days.
create or replace function public.top_shops(p_city text)
returns table (shop text, area text, reports int, today int, median_making numeric, median_rate_22k numeric)
language sql stable security definer set search_path = public as $$
  select min(q.shop) as shop,
         mode() within group (order by q.area) as area,
         count(*)::int as reports,
         count(*) filter (where q.created_at::date = (now() at time zone 'Asia/Kolkata')::date)::int as today,
         round(percentile_cont(0.5) within group (order by q.making_pct)::numeric, 1) as median_making,
         round(percentile_cont(0.5) within group (order by q.rate_per_g / case q.purity when '24K' then 1 when '22K' then 0.916 else 0.75 end * 0.916)::numeric) as median_rate_22k
  from public.quotes q
  where q.city = p_city and q.created_at > now() - interval '7 days'
  group by lower(q.shop)
  order by median_making asc, reports desc
  limit 3
$$;

-- Shop names seen in a city (last 90 days), for autocomplete.
create or replace function public.shop_names(p_city text)
returns table (shop text)
language sql stable security definer set search_path = public as $$
  select min(q.shop) from public.quotes q
  where q.city = p_city and q.created_at > now() - interval '90 days'
  group by lower(q.shop) order by count(*) desc limit 50
$$;

revoke all on function public.top_shops(text), public.shop_names(text) from public;
grant execute on function public.top_shops(text), public.shop_names(text) to anon;
