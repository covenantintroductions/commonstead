-- Commonstead Supabase schema
create extension if not exists pgcrypto;
create table if not exists profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  profile_type text check (profile_type in ('personal','business')) default 'personal',
  display_name text,
  business_name text,
  category text,
  bio text,
  phone text,
  email text,
  address text,
  zip text,
  service_area text,
  website text,
  avatar_url text,
  banner_url text,
  accepts_barter boolean default false,
  barter_terms text,
  verified boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
create table if not exists listings (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid references profiles(id) on delete cascade,
  title text not null,
  description text,
  category text,
  price text,
  zip text,
  latitude numeric,
  longitude numeric,
  image_url text,
  accepts_barter boolean default false,
  barter_terms text,
  status text default 'active',
  created_at timestamptz default now()
);
create table if not exists bulletin_posts (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid references profiles(id) on delete cascade,
  title text not null,
  body text,
  category text,
  image_url text,
  accepts_barter boolean default false,
  tags text[] default '{}',
  created_at timestamptz default now()
);
create table if not exists meetup_suggestions (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  address text,
  zip text,
  latitude numeric,
  longitude numeric,
  type text,
  created_at timestamptz default now()
);
alter table profiles enable row level security;
alter table listings enable row level security;
alter table bulletin_posts enable row level security;
create policy "Public profiles are viewable" on profiles for select using (true);
create policy "Users update own profile" on profiles for update using (auth.uid() = id);
create policy "Users insert own profile" on profiles for insert with check (auth.uid() = id);
create policy "Public listings are viewable" on listings for select using (status = 'active');
create policy "Users manage own listings" on listings for all using (auth.uid() = owner_id) with check (auth.uid() = owner_id);
create policy "Public bulletin posts are viewable" on bulletin_posts for select using (true);
create policy "Users manage own bulletin" on bulletin_posts for all using (auth.uid() = profile_id) with check (auth.uid() = profile_id);
