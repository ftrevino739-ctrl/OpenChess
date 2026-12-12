-- OpenChess account profiles for Supabase.
-- Run this file in the Supabase SQL Editor.

create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint profiles_username_length check (char_length(username) between 3 and 20),
  constraint profiles_username_format check (username ~ '^[A-Za-z0-9_]+$')
);

create unique index if not exists profiles_username_case_insensitive
  on public.profiles (lower(username));

alter table public.profiles enable row level security;

drop policy if exists "Usernames are public" on public.profiles;
create policy "Usernames are public"
  on public.profiles for select
  to anon, authenticated
  using (true);

drop policy if exists "Users can create their own profile" on public.profiles;
create policy "Users can create their own profile"
  on public.profiles for insert
  to authenticated
  with check (auth.uid() = id);

drop policy if exists "Users can update their own profile" on public.profiles;
create policy "Users can update their own profile"
  on public.profiles for update
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  requested_username text;
  chosen_username text;
  suffix text;
begin
  requested_username := regexp_replace(
    coalesce(
      nullif(new.raw_user_meta_data ->> 'username', ''),
      nullif(split_part(coalesce(new.email, ''), '@', 1), ''),
      'player'
    ),
    '[^A-Za-z0-9_]',
    '',
    'g'
  );

  requested_username := left(coalesce(nullif(requested_username, ''), 'player'), 20);
  if char_length(requested_username) < 3 then
    requested_username := 'player';
  end if;

  chosen_username := requested_username;

  if exists (
    select 1
    from public.profiles
    where lower(username) = lower(chosen_username)
      and id <> new.id
  ) then
    suffix := substr(replace(new.id::text, '-', ''), 1, 6);
    chosen_username := left(requested_username, 13) || '_' || suffix;
  end if;

  insert into public.profiles (id, username)
  values (new.id, chosen_username)
  on conflict (id) do update
    set updated_at = now();

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
