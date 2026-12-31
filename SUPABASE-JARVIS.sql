-- Jarvis — login e dados na nuvem (Supabase, mesmo projeto da Rede Cristã)
-- Rodar uma vez no Supabase: SQL Editor -> New query -> colar -> Run.
-- Sem rodar, o Jarvis funciona só neste celular e avisa na tela.
-- Com o SQL, mercado e lembretes acompanham a conta em qualquer aparelho.
-- Só o dono vê os próprios dados (RLS). Senhas ficam no Supabase Auth.

create table if not exists public.jarvis_dados (
  usuario_id uuid primary key references auth.users(id) on delete cascade,
  mercado jsonb not null default '[]'::jsonb,
  lembretes jsonb not null default '[]'::jsonb,
  atualizado_em timestamptz default now()
);

alter table public.jarvis_dados enable row level security;

drop policy if exists "ver meus dados jarvis" on public.jarvis_dados;
create policy "ver meus dados jarvis" on public.jarvis_dados
  for select using (auth.uid() = usuario_id);

drop policy if exists "salvar meus dados jarvis" on public.jarvis_dados;
create policy "salvar meus dados jarvis" on public.jarvis_dados
  for insert with check (auth.uid() = usuario_id);

drop policy if exists "atualizar meus dados jarvis" on public.jarvis_dados;
create policy "atualizar meus dados jarvis" on public.jarvis_dados
  for update using (auth.uid() = usuario_id)
  with check (auth.uid() = usuario_id);

drop policy if exists "apagar meus dados jarvis" on public.jarvis_dados;
create policy "apagar meus dados jarvis" on public.jarvis_dados
  for delete using (auth.uid() = usuario_id);
