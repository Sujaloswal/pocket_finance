-- Categories and transactions tables. Supabase auth manages users.
create extension if not exists pgcrypto;

create table categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  color text default '#2196F3',
  user_id uuid references auth.users(id) on delete cascade,
  created_at timestamptz default now()
);

create table transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  amount numeric not null,
  type text not null check (type in ('income','expense')),
  category_id uuid references categories(id),
  note text,
  date date not null default current_date,
  receipt_url text,
  created_at timestamptz default now()
);

create index on transactions (user_id);
create index on categories (user_id);

-- Enable RLS and policies (recommended)
alter table transactions enable row level security;
create policy "users can manage own transactions" on transactions
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

alter table categories enable row level security;
create policy "users can manage own categories" on categories
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
