# Treinos

App pessoal de treinos (academia, jiu-jítsu e treino livre). Funciona no celular, instala na tela inicial e funciona sem internet.

- `index.html`: o app inteiro (convertido do `original/app-treinos-v2.html`, sem mudar visual nem funções).
- Dados guardados no próprio aparelho (`localStorage`, chave `treinos-v1`). Faça backups pela aba **Rotinas → Baixar backup**.
- `sw.js`: guarda o app para uso offline. **Ao mudar qualquer arquivo, aumente `VERSION` no `sw.js`** para os celulares pegarem a versão nova.
- `fonts/`: Barlow e Barlow Condensed (licença SIL OFL, ver `fonts/OFL.txt`).
- `original/`: o arquivo original do claude.ai e o guia de migração, guardados como referência.

Testar no computador: `python3 -m http.server` nesta pasta e abrir http://localhost:8000.
