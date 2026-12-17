-- สำหรับติดตั้งใหม่ (ผู้ใช้เดียว ไม่มีล็อกอิน)
-- ถ้าตารางมีอยู่แล้ว ให้รัน migration.sql แทน
create table categories(
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default '00000000-0000-0000-0000-000000000000',
 name text not null, type text not null check(type in('income','expense')),
 budget numeric(12,2) not null default 0 check(budget>=0),
 unique(user_id,type,name), unique(id,user_id));
create table transactions(
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null default '00000000-0000-0000-0000-000000000000',
 category_id uuid not null,
 amount numeric(12,2) not null check(amount>0),
 account text not null default 'เงินสด', note text not null default '',
 occurred_on date not null default current_date,
 created_at timestamptz not null default now(),
 foreign key(category_id,user_id) references categories(id,user_id));
create index on transactions(user_id,occurred_on desc);
alter table categories enable row level security;
alter table transactions enable row level security;
create policy open_access on categories   for all to anon, authenticated using(true) with check(true);
create policy open_access on transactions for all to anon, authenticated using(true) with check(true);
