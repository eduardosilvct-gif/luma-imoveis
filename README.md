# Luma Imóveis

Site institucional e painel privado de imóveis da corretora Aline de Assis Cavalcante.

Os arquivos públicos do site ficam em `public/`. No Render, configure um Static Site com Publish Directory `public`.

Antes de publicar as alterações da galeria, execute `supabase/migrations/20261212_add_property_photos.sql` no SQL Editor do projeto Supabase. A migração cria a tabela das fotos e converte as fotos principais já cadastradas em galerias de uma imagem.

Para a descrição dos imóveis e os campos opcionais de quartos e vagas, execute `supabase/migrations/20261212_add_property_description.sql` no SQL Editor do Supabase.
