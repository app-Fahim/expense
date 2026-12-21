create table if not exists public.expense_transactions (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 type text not null check (type in ('income','expense')),
 amount numeric(14,2) not null check (amount > 0),
 category text not null default 'Other',
 date date not null default current_date,
 note text,
 created_at timestamptz not null default now()
);
create index if not exists expense_transactions_user_date_idx on public.expense_transactions(user_id,date desc);
alter table public.expense_transactions enable row level security;
drop policy if exists "Users can read own transactions" on public.expense_transactions;
create policy "Users can read own transactions" on public.expense_transactions for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own transactions" on public.expense_transactions;
create policy "Users can insert own transactions" on public.expense_transactions for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own transactions" on public.expense_transactions;
create policy "Users can update own transactions" on public.expense_transactions for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users can delete own transactions" on public.expense_transactions;
create policy "Users can delete own transactions" on public.expense_transactions for delete to authenticated using (auth.uid() = user_id);
grant select,insert,update,delete on public.expense_transactions to authenticated;