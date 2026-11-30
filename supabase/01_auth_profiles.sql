-- AdHub step 1: profiles + wallets, created automatically at sign-up.
-- Run in Supabase: SQL Editor > New query > paste > Run.

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  email text,
  referral_code text unique not null default substr(md5(random()::text || clock_timestamp()::text), 1, 8),
  referred_by text,
  status text not null default 'active' check (status in ('active','suspended')),
  created_at timestamptz not null default now()
);

create table public.wallets (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  available numeric(14,4) not null default 0 check (available >= 0),
  pending   numeric(14,4) not null default 0 check (pending >= 0),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.wallets  enable row level security;

create policy "read own profile" on public.profiles for select to authenticated using (auth.uid() = id);
create policy "read own wallet"  on public.wallets  for select to authenticated using (auth.uid() = user_id);

-- Users can read their own rows and change ONLY their name. Balances and status are server-only.
revoke all on public.profiles from anon, authenticated;
revoke all on public.wallets  from anon, authenticated;
grant select on public.profiles to authenticated;
grant update (full_name) on public.profiles to authenticated;
grant select on public.wallets to authenticated;
create policy "update own name" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

create function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles (id, email, full_name, referred_by)
  values (new.id, new.email,
          left(coalesce(new.raw_user_meta_data->>'full_name',''), 100),
          left(nullif(new.raw_user_meta_data->>'referral_code',''), 20));
  insert into public.wallets (user_id) values (new.id);
  return new;
end $$;

create trigger on_auth_user_created after insert on auth.users
for each row execute function public.handle_new_user();
