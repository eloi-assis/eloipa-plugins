---
name: atualizar-skills
description: Força a conta do dono a buscar a versão mais nova das skills parco e esteira, e confere a memoria. Use só quando o dono pedir "atualizar skills", "atualize as skills" ou perguntar se elas estão na última versão.
---

# Atualizar skills

A conta relê os plugins do catálogo quando o repositório `eloi-assis/eloipa-plugins` recebe um commit. Commit só no parco ou na esteira não chega sozinho.

1. Tenha o `eloi-assis/eloipa-plugins` na sessão com permissão de envio. Na nuvem, se ele faltar, peça com a ferramenta `add_repo` (`access: "push"`) e clone.
2. Na pasta dele, no `main`, rode `./atualizar.sh`. O pedido do dono autoriza esse envio, e só ele.
3. Se a sessão tiver acesso ao `eloi-assis/memoria`, compare a pasta `plugin/` do `main` com a memoria instalada (`~/.claude/plugins/synced/*/memoria`). Ela tem marketplace próprio e chega a cada envio ao `main` dela; o `atualizar.sh` não a alcança. Se estiver atrás, diga ao dono para usar "Check for updates" no marketplace `memoria`, em claude.ai/customize/plugins.
4. Diga ao dono os commits enviados e que a versão nova vale em sessão nova: a sessão aberta segue com a que carregou.

Para provar que chegou, numa sessão nova compare `~/.claude/plugins/synced/*/esteira` e `.../parco` com o `main` de cada repositório (`diff -rq`). O cabeçalho dos `SKILL.md` pode vir reformatado; isso não é diferença de versão.

Nunca copie skill para dentro de um projeto para "atualizar".
