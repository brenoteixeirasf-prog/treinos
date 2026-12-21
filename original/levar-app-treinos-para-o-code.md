# App de treinos: como levar tudo para outra conta

Guarde este arquivo junto com os outros dois (ver Parte 1). Com os três você recria o app do zero, mesmo sem acesso à conta antiga.

---

## Parte 1: antes de sair da conta atual

Guarde estes 3 arquivos em um lugar seu (Google Drive, iCloud, e-mail para você mesmo):

1. **O app**: `app-treinos-v2.html`. É o arquivo com todo o código. Baixe pelo cartão do arquivo na conversa.
2. **O backup dos seus treinos**: abra o app, vá na aba **Rotinas**, role até o fim e toque em **Baixar backup**. Vai gerar `treinos-backup-AAAA-MM-DD.json`.
3. **Este guia**: `levar-app-treinos-para-o-code.md`.

Importante: os treinos que o app guarda "na nuvem" ficam presos à conta antiga. Não dá para transferi-los para outra conta. O arquivo de backup é o único jeito de levar seus treinos.

Dica: faça um backup novo no dia em que for trocar de conta, para levar os treinos mais recentes.

---

## Parte 2: na outra conta, usando o Claude Code

1. Crie uma pasta nova no computador, por exemplo `app-treinos`.
2. Coloque dentro dela os 3 arquivos da Parte 1.
3. Abra o Claude Code dentro dessa pasta (veja como instalar e abrir em docs.claude.com).
4. Cole o **prompt mestre** da Parte 3 e envie.
5. Quando o Claude Code terminar, abra o link que ele passar, entre na aba **Rotinas** e toque em **Restaurar** com o arquivo `.json` do backup.
6. No celular, abra o link e adicione à tela inicial:
   - iPhone: Safari, Compartilhar, "Adicionar à Tela de Início".
   - Android: Chrome, menu de três pontos, "Instalar app".
7. Faça o teste final da Parte 5.

---

## Parte 3: prompt mestre (copie e cole no Claude Code)

```
Contexto: tenho um app pessoal de treinos (academia e jiu-jítsu) em um único arquivo, app-treinos-v2.html, nesta pasta. Ele foi feito para rodar dentro do claude.ai e usa claude.use("db"), claude.use("user") e claude.use("downloads"). Também tenho o backup dos meus dados (treinos-backup-*.json) e o arquivo levar-app-treinos-para-o-code.md com a especificação completa do app.

Tarefas:
1. Leia o app e a especificação. Não mude o visual nem as funções.
2. Transforme em um site independente e instalável (PWA): manifest, ícone, service worker para funcionar offline, fontes Barlow e Barlow Condensed guardadas localmente.
3. Remova o uso de claude.use. Guarde tudo em localStorage (chave "treinos-v1"). Troque "salvar imagem" e "baixar backup" por download normal (Blob + link download) e mantenha o compartilhar com navigator.share, com a tela de imagem para segurar e salvar como alternativa.
4. Mantenha a restauração de backup lendo o formato JSON descrito na especificação.
5. Publique de graça (GitHub Pages ou Netlify). Me explique quais contas preciso criar e me passe o link.
6. Teste: registrar treino de academia, de jiu e livre; resumo; backup; restaurar; funcionar sem internet.

Depois, se eu pedir, adicione login e sincronização entre celular e computador (Supabase ou Firebase), mantendo o localStorage como cache offline.
```

---

## Parte 4: especificação do app (para recriar se o arquivo HTML se perder)

### Visual e geral
- Em português do Brasil, feito para celular, com modo claro e escuro.
- Fontes: Barlow (texto) e Barlow Condensed (títulos e números).
- Cores por tipo de treino: Academia azul `#2F5DA8`, Jiu-jítsu vermelho `#B3262E`, Treino livre ocre `#9A6B0C`.
- Barra de navegação fixa embaixo: **Hoje**, **Rotinas**, **Histórico**.

### Aba Hoje
- Faixa dos últimos 7 dias, clicável, com pontos coloridos por treino feito. Dá para ter vários treinos no mesmo dia.
- Campo "Esqueceu um treino? Escolha outra data" e botão "Voltar para hoje".
- Lista "Feito hoje" (ou "Feito neste dia") e 3 botões: Academia, Jiu-jítsu, Treino livre.

### Academia
- Campos: Data, Início, Fim (opcional) e escolha da rotina (A, B ou C).
- Cada exercício vira um cartão com tabela Série, Kg, Reps e um botão ✓ por série.
- Ao concluir uma série, dispara o timer de descanso do exercício. O timer fica fixo embaixo, com botões −15 s, +15 s e Pular, e avisa com bipe e vibração. Não dispara depois da última série do treino.
- Botão "+ Série" para adicionar série extra.
- Cardio (esteira): usa as colunas Km e Tempo (por exemplo 2 km e 20:00).
- Tempo total: do Início até o Fim, ou até o momento de salvar, se for hoje e o Fim estiver vazio.

### Jiu-jítsu e Treino livre
- Campos: Data, Início, Fim (a duração é calculada e funciona passando da meia-noite) e anotações ("o que foi feito").
- O Treino livre tem também o campo "O que você fez?".

### Aba Rotinas
- Abas no topo para escolher a rotina (3 rotinas); o nome é editável.
- Cada exercício tem: nome, tipo (Musculação ou Cardio), músculo (automático pelo nome ou escolhido), séries, kg, reps (ou km e tempo no cardio) e descanso em segundos.
- Botões para subir, descer e remover exercício, "+ Adicionar exercício" e "Copiar esta rotina para…" (pede um segundo toque para confirmar a substituição).
- Cartão **Backup**: "Baixar backup" (JSON) e "Restaurar" (junta os treinos pelo id e substitui as rotinas).

### Resumo ao salvar o treino
- Imagem 1080×1080 com fundo transparente e painel escuro translúcido (para usar em story sobre uma foto).
- Academia: tempo total, volume (soma de kg × reps das séries feitas), séries feitas, até 3 músculos com barras e o cardio. Jiu-jítsu e livre: duração e horário.
- Botões: Compartilhar (navigator.share com arquivo), Salvar imagem e Concluir.
- Detecção de músculo pelo nome: palavras-chave como supino e crucifixo (Peito), puxada e remada (Costas), desenvolvimento e lateral (Ombros), rosca (Bíceps), tríceps (Tríceps), agachamento, leg e extensora (Pernas), entre outras.

### Aba Histórico
- Treinos agrupados por dia, com "Ver resumo" e "Excluir" (com confirmação).

### Dados (chave de armazenamento: `treinos-v1`)
```json
{
  "seed": 1,
  "routines": [
    { "name": "Treino A",
      "exs": [ { "n": "Crucifixo (Máquina)", "sets": 3, "kg": "100", "reps": "12",
                 "rest": 120, "type": "", "muscle": "" } ] }
  ],
  "logs": [
    { "id": 1734567890123, "type": "gym", "date": "2026-12-17", "rname": "Treino A",
      "start": "18:00", "end": "19:10", "min": 70,
      "items": [ { "n": "Crucifixo (Máquina)", "type": "", "muscle": "Peito", "rest": 120,
                   "sets": [ { "kg": "100", "reps": "12", "done": true } ] } ] },
    { "id": 1734567890456, "type": "bjj", "date": "2026-12-17",
      "start": "19:30", "end": "21:00", "min": 90, "note": "Guarda fechada, 5 rolas" },
    { "id": 1734567890789, "type": "free", "title": "Corrida", "date": "2026-12-17",
      "start": "07:00", "end": "07:40", "min": 40, "note": "" }
  ]
}
```
- `type: "cardio"` no exercício significa que `kg` guarda os km e `reps` guarda o tempo (por exemplo `"20:00"`).
- O arquivo de backup tem exatamente este formato.

### Treino A cadastrado (descanso de 2 min em todos)
- Crucifixo (Máquina): 3 séries, 12 reps, 100 kg
- Supino Inclinado (Barra): 3 séries, 10 reps, 60 kg
- Desenvolvimento de Ombros (Máquina de Anilhas): 4 séries, 11 reps, 70 kg
- Extensão de Tríceps Acima da Cabeça (Cabo): 3 séries, 24 reps, 15 kg
- Tríceps na Polia: 3 séries, 15 reps, 30 kg
- Esteira (cardio): 1 série, 2 km, 20:00

Treinos B e C: monte na aba Rotinas (ainda não foram cadastrados).

---

## Parte 5: teste final no app novo

- [ ] Restaurou o backup e os treinos antigos aparecem no Histórico
- [ ] Registrou um treino de academia (timer de descanso toca ao concluir a série)
- [ ] Registrou um jiu-jítsu com início e fim
- [ ] Registrou um treino em um dia anterior
- [ ] O resumo aparece e os botões Compartilhar e Salvar imagem funcionam no celular
- [ ] Baixou um backup novo
- [ ] Abriu o app com o modo avião ligado e ele funciona
