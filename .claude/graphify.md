## Mapa do código (graphify)

Este projeto usa o graphify: um mapa do código em `graphify-out/` (funções, arquivos e ligações).
O mapa não fica no git. `.claude/hooks/graphify.sh` gera ele no começo de cada sessão, em segundo plano.
Se `graphify-out/graph.json` ainda não existir, rode `graphify update .` (segundos, sem custo de API).

Regras:
- Consulte o mapa antes do primeiro grep, busca ou leitura de arquivo para entender o código, e repasse esta regra a qualquer subagente que explore código.
- Buscas pontuais (respondem `arquivo:linha`): `graphify def NOME`, `graphify callers NOME` / `graphify callees NOME` (`--depth 3` para ir mais fundo), `graphify chain DE PARA`, `graphify importers ARQUIVO`, `graphify tests NOME`, `graphify outline ARQUIVO`. `callers` já confere com o rg; não repita a busca.
- Perguntas amplas: `graphify query "<pergunta>"`; relações: `graphify path "<A>" "<B>"`; conceitos: `graphify explain "<conceito>"`; seções de Markdown: `graphify section "<título>"`.
- Leia arquivos inteiros só nas linhas que esses comandos apontarem. `graphify-out/GRAPH_REPORT.md` só para visão geral da arquitetura.
- Depois de mudar código, rode `graphify update .` para manter o mapa em dia.
- Quando o usuário digitar `/graphify`, use a skill em `.claude/skills/graphify/SKILL.md`.
