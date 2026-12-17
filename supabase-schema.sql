-- Rodar uma vez no SQL Editor do Supabase (projeto novo ou existente).
create table if not exists public.prontuario_state (
  id integer primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.prontuario_state enable row level security;
drop policy if exists "prontuario read" on public.prontuario_state;
drop policy if exists "prontuario write" on public.prontuario_state;
-- Área médica sem login (decisão da clínica): quem tem o link lê e marca receita feita.
create policy "prontuario read" on public.prontuario_state for select to anon, authenticated using (true);
create policy "prontuario write" on public.prontuario_state for all to anon, authenticated using (true) with check (true);
