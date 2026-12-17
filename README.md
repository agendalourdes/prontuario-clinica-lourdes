# Prontuário Clínica Lourdes (site)

Site estático (index.html + config.js), mesmo padrão do catálogo de imóveis:
GitHub (agendalourdes) → Vercel → dados no Supabase.

## Publicar
1. Criar repositório `prontuario-clinica-lourdes` no GitHub e subir estes arquivos.
2. No Supabase, rodar `supabase-schema.sql` no SQL Editor.
3. Preencher `config.js` com a URL do projeto e a chave pública (anon/publishable).
4. Importar o repositório na Vercel e publicar. O link gerado é o que vai para o médico e a cunhada.

## Uso
- Área Médica: sem login. Busca por nome, filtro Hoje/Todos/data, aviso clicável de receitas pendentes, botão "Já fiz a receita".
- Administração: primeiro acesso cria login e senha (um só, compartilhado). Cadastra paciente (nome e telefone), atendimentos (consulta/retorno/aplicação), receitas (foto/PDF ou digitada) e aplicações. Marca receita pendente.
- Paciente fictícia "Luísa Exemplo" vem de demonstração, editável/excluível.

## Aviso
A área médica não pede senha: qualquer pessoa com o link vê os pacientes.
Mandar o link só para o médico e para a cunhada.
