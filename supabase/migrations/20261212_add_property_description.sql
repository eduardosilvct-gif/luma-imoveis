alter table public.imoveis
  alter column quartos drop not null,
  alter column vagas drop not null,
  add column descricao text;

create or replace view public.imoveis_publicos as
select
  id,
  titulo,
  bairro,
  cidade,
  estado,
  preco,
  area_m2,
  quartos,
  vagas,
  imagem_url,
  etiqueta,
  created_at,
  descricao
from public.imoveis
where publicado = true;
