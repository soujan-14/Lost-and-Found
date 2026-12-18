-- Foundly database schema
create extension if not exists pgcrypto;
create table if not exists public.items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 2 and 120),
  description text not null check (char_length(description) between 5 and 2000),
  category text not null,
  location text not null,
  item_type text not null check (item_type in ('lost','found')),
  status text not null default 'open' check (status in ('open','claimed','returned','closed')),
  event_date date,
  image_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists items_search_idx on public.items using gin (to_tsvector('english', title || ' ' || description || ' ' || location));
create index if not exists items_type_status_idx on public.items(item_type,status,created_at desc);
create table if not exists public.claims (
  id uuid primary key default gen_random_uuid(),
  item_id uuid not null references public.items(id) on delete cascade,
  claimant_id uuid not null references auth.users(id) on delete cascade,
  message text not null check (char_length(message) between 10 and 1000),
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz not null default now(),
  unique(item_id,claimant_id)
);
alter table public.items enable row level security;
alter table public.claims enable row level security;
create policy "Anyone can view open items" on public.items for select using (status <> 'closed');
create policy "Users create own items" on public.items for insert to authenticated with check (auth.uid() = user_id);
create policy "Owners update own items" on public.items for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Owners delete own items" on public.items for delete to authenticated using (auth.uid() = user_id);
create policy "Claimants and owners view claims" on public.claims for select to authenticated using (auth.uid() = claimant_id or exists(select 1 from public.items where items.id = claims.item_id and items.user_id = auth.uid()));
create policy "Users create claims for others items" on public.claims for insert to authenticated with check (auth.uid() = claimant_id and exists(select 1 from public.items where items.id = claims.item_id and items.user_id <> auth.uid() and items.status = 'open'));
create policy "Owners update claim status" on public.claims for update to authenticated using (exists(select 1 from public.items where items.id = claims.item_id and items.user_id = auth.uid())) with check (exists(select 1 from public.items where items.id = claims.item_id and items.user_id = auth.uid()));
insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('item-photos','item-photos',true,5242880,array['image/jpeg','image/png','image/webp']) on conflict (id) do nothing;
create policy "Public can view item photos" on storage.objects for select using (bucket_id = 'item-photos');
create policy "Users upload own item photos" on storage.objects for insert to authenticated with check (bucket_id = 'item-photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "Users update own item photos" on storage.objects for update to authenticated using (bucket_id = 'item-photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "Users delete own item photos" on storage.objects for delete to authenticated using (bucket_id = 'item-photos' and (storage.foldername(name))[1] = auth.uid()::text);
