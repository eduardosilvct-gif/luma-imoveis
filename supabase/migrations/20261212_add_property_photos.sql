create table public.imovel_fotos (
  id uuid primary key default gen_random_uuid(),
  imovel_id uuid not null references public.imoveis (id) on delete cascade,
  owner_id uuid not null references auth.users (id) on delete cascade,
  url text not null check (url ~ '^https://'),
  storage_path text,
  ordem smallint not null check (ordem between 0 and 9),
  created_at timestamptz not null default now(),
  unique (imovel_id, ordem)
);

insert into public.imovel_fotos (imovel_id, owner_id, url, ordem)
select id, owner_id, imagem_url, 0
from public.imoveis
where nullif(btrim(imagem_url), '') is not null
on conflict (imovel_id, ordem) do nothing;

alter table public.imovel_fotos enable row level security;

create policy "Public can view photos of published properties"
  on public.imovel_fotos
  for select
  to anon, authenticated
  using (
    owner_id = (select auth.uid())
    or exists (
      select 1
      from public.imoveis_publicos
      where imoveis_publicos.id = imovel_fotos.imovel_id
    )
  );

create policy "Owners can add property photos"
  on public.imovel_fotos
  for insert
  to authenticated
  with check (
    owner_id = (select auth.uid())
    and exists (
      select 1
      from public.imoveis
      where imoveis.id = imovel_fotos.imovel_id
        and imoveis.owner_id = (select auth.uid())
    )
  );

create policy "Owners can update property photos"
  on public.imovel_fotos
  for update
  to authenticated
  using (owner_id = (select auth.uid()))
  with check (
    owner_id = (select auth.uid())
    and exists (
      select 1
      from public.imoveis
      where imoveis.id = imovel_fotos.imovel_id
        and imoveis.owner_id = (select auth.uid())
    )
  );

create policy "Owners can remove property photos"
  on public.imovel_fotos
  for delete
  to authenticated
  using (owner_id = (select auth.uid()));

grant select on public.imovel_fotos to anon, authenticated;
grant insert, update, delete on public.imovel_fotos to authenticated;

create index imovel_fotos_property_order_idx
  on public.imovel_fotos (imovel_id, ordem);
