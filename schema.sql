-- =====================================================================
-- GB ACHADOS — Envio WhatsApp (área privada) — banco mínimo
-- Só precisa de UMA coisa: saber QUEM pode entrar (tabela admins).
-- Se você já usava o banco da versão anterior, NÃO precisa rodar nada:
-- a tabela admins e a função is_admin() já existem e continuam valendo.
-- É seguro executar mais de uma vez (idempotente).
-- =====================================================================

create table if not exists public.admins (
  user_id     uuid primary key references auth.users(id) on delete cascade,
  email       text,
  created_at  timestamptz not null default now()
);

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to authenticated;

alter table public.admins enable row level security;
drop policy if exists "read admins" on public.admins;
create policy "read admins" on public.admins for select to authenticated using (user_id = auth.uid() or public.is_admin());

revoke all on public.admins from anon, authenticated;
grant select on public.admins to authenticated;

-- Autorizar a SUA conta (crie o usuário antes em Authentication > Users > Add user, com Auto Confirm):
-- insert into public.admins (user_id, email)
-- select id, email from auth.users where email = 'SEU_EMAIL@exemplo.com'
-- on conflict (user_id) do nothing;

notify pgrst, 'reload schema';
