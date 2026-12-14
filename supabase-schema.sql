-- Starter schema only; production policies and backend workflows are still required.
create table if not exists public.jobs (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null,
  employer text,
  location text,
  salary text,
  eligibility text,
  status text not null default 'draft',
  created_at timestamptz not null default now()
);
create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  job_id uuid references public.jobs(id),
  applicant_name text not null,
  mobile text not null,
  email text,
  city text,
  education text,
  experience text,
  status text not null default 'submitted',
  created_at timestamptz not null default now()
);
create table if not exists public.payments (
  id uuid primary key default gen_random_uuid(),
  application_id uuid references public.applications(id),
  provider text,
  provider_payment_id text,
  amount_paise integer not null,
  status text not null default 'pending',
  verified_at timestamptz
);
alter table public.jobs enable row level security;
alter table public.applications enable row level security;
alter table public.payments enable row level security;
-- Add carefully tested policies and server-side functions before production use.
