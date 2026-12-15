-- RanSafar database (Supabase / Postgres, free tier)
create table vendors (
  id uuid primary key default gen_random_uuid(),
  owner uuid references auth.users,
  name text not null, type text not null, area text, phone text not null,
  price int, description text, status text not null default 'pending', -- pending | approved | rejected
  created_at timestamptz default now()
);
create table listings (
  id uuid primary key default gen_random_uuid(),
  vendor_id uuid references vendors on delete cascade,
  category text not null check (category in ('hotel','home','food','tour','ride','craft')),
  name text not null, area text, highlights text, price int, unit text,
  rating numeric(2,1), photos text[] default '{}', lat double precision, lng double precision,
  is_sample boolean default false, created_at timestamptz default now()
);
create table bookings (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid references listings on delete cascade,
  guest_name text not null, phone text not null, date date not null, guests text,
  status text not null default 'new', -- new | confirmed | cancelled
  created_at timestamptz default now()
);
create table places (
  id serial primary key, region text check (region in ('north','gujarat')),
  name text not null, km_from_deesa int, description text, best_season text
);
create table profiles (id uuid primary key references auth.users, role text default 'tourist'); -- tourist | vendor | admin

alter table vendors enable row level security;
alter table listings enable row level security;
alter table bookings enable row level security;
alter table places enable row level security;
create or replace function is_admin() returns boolean language sql stable as
  $$ select exists(select 1 from profiles where id = auth.uid() and role = 'admin') $$;
create policy "read listings" on listings for select using (true);
create policy "read places" on places for select using (true);
create policy "admin listings" on listings for all using (is_admin());
create policy "register vendor" on vendors for insert with check (true);
create policy "vendor sees own" on vendors for select using (owner = auth.uid() or is_admin());
create policy "admin vendors" on vendors for update using (is_admin());
create policy "create booking" on bookings for insert with check (true);
create policy "see bookings" on bookings for select using (
  is_admin() or exists(select 1 from listings l join vendors v on v.id = l.vendor_id
                       where l.id = listing_id and v.owner = auth.uid()));
