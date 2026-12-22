-- WorkerBook (placeholder name) — Supabase schema
-- Run in Supabase Dashboard > SQL Editor. RLS: har company ka data sirf usi ke members ko.
create extension if not exists pgcrypto;

create table public.companies(
  id uuid primary key default gen_random_uuid(),
  name text not null,
  logo_url text,                       -- optional DP
  address text,                        -- optional
  plan text not null default 'free' check(plan in ('free','paid')),
  plan_expires_at timestamptz,
  feature_flags jsonb not null default '{"phone_otp":false,"csv_export":true}'::jsonb,
  created_at timestamptz default now()
);
create table public.profiles(
  id uuid primary key references auth.users(id) on delete cascade,
  company_id uuid references public.companies(id) on delete cascade,
  owner_name text not null,
  mobile text not null,
  role text not null default 'owner' check(role in ('owner','supervisor')),
  created_at timestamptz default now()
);
create table public.workers(
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  name text not null, mobile text, details text, photo_url text,
  daily_amount numeric not null check(daily_amount>=0),
  active boolean default true, created_at timestamptz default now()
);
create table public.projects(
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  name text not null, location text, active boolean default true,
  created_at timestamptz default now()
);
create table public.attendance(
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references public.companies(id) on delete cascade,
  worker_id uuid not null references public.workers(id) on delete cascade,
  project_id uuid references public.projects(id) on delete set null,
  day date not null, status text not null check(status in ('P','A')),
  amount_snapshot numeric,             -- us din ka rate, baad me rate badle to purana report na badle
  created_by uuid references auth.users(id),
  unique(worker_id, day)
);
create index on public.attendance(company_id, day);
create index on public.workers(company_id);
create index on public.projects(company_id);

alter table public.companies enable row level security;
alter table public.profiles enable row level security;
alter table public.workers enable row level security;
alter table public.projects enable row level security;
alter table public.attendance enable row level security;

create or replace function public.my_company() returns uuid language sql stable security definer as
$$ select company_id from public.profiles where id = auth.uid() $$;

create policy "own company" on public.companies for all
  using(id = public.my_company()) with check(id = public.my_company());
create policy "own profile" on public.profiles for all
  using(id = auth.uid()) with check(id = auth.uid());
create policy "company workers" on public.workers for all
  using(company_id = public.my_company()) with check(company_id = public.my_company());
create policy "company projects" on public.projects for all
  using(company_id = public.my_company()) with check(company_id = public.my_company());
create policy "company attendance" on public.attendance for all
  using(company_id = public.my_company()) with check(company_id = public.my_company());
-- Note: pehli baar company+profile banane ke liye ek RPC (security definer) lagega jo
-- auth user ke liye company row + profile row ek saath banaye. Paid plan baad me
-- companies.plan='paid' karke feature_flags se unlock hoga, schema badalna nahi padega.
