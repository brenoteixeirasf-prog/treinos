# Treinos

App pessoal de treinos (academia, jiu-jítsu e treino livre). Funciona no celular, instala na tela inicial e funciona sem internet.

- `index.html`: o app inteiro (convertido do `original/app-treinos-v2.html`, sem mudar visual nem funções).
- Dados guardados no próprio aparelho (`localStorage`, chave `treinos-v1`). Faça backups pela aba **Ajustes → Baixar backup**.
- `sw.js`: guarda o app para uso offline. **Ao mudar qualquer arquivo, aumente `VERSION` no `sw.js`** para os celulares pegarem a versão nova.
- `fonts/`: Barlow e Barlow Condensed (licença SIL OFL, ver `fonts/OFL.txt`).
- `original/`: o arquivo original do claude.ai e o guia de migração, guardados como referência.

Testar no computador: `python3 -m http.server` nesta pasta e abrir http://localhost:8000.

## Login e sincronização (Supabase)

- `supabase/schema.sql`: tabelas `logs` e `routines`, cada pessoa só acessa os próprios dados (RLS).
- No `index.html`, preencha `SB_URL` e `SB_KEY` (a chave pública "anon"/"publishable", nunca a `service_role`). Sem isso, o app funciona como antes, só no aparelho.
- O `localStorage` continua sendo a cópia principal; a sincronização roda ao entrar, ao abrir o app, ao salvar e quando a internet volta.
- `vendor/supabase.js`: biblioteca supabase-js (UMD), guardada localmente para funcionar offline.
