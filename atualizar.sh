#!/usr/bin/env bash
# Faz a conta do dono buscar a versão mais nova de cada plugin do catálogo.
# A conta só relê os repositórios dos plugins quando este repositório recebe um commit. O roteiro anota em
# versoes.json o commit atual de cada um e a hora do pedido (por isso há sempre o que gravar) e envia ao main.
# Uso: ./atualizar.sh   (precisa de git e jq, e de permissão para enviar ao main)
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

[ "$(git symbolic-ref -q --short HEAD)" = main ] || { echo "atualizar: rode no main." >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "atualizar: há mudança não gravada nesta pasta." >&2; exit 1; }
git pull -q --ff-only origin main

novo=$(jq -n --arg h "$(date -u +%Y-%m-%dT%H:%M:%SZ)" '{pedido_em: $h, commits: {}}')
urls=$(jq -r '[.plugins[].source | objects | .url // "https://github.com/\(.repo).git"] | unique[]' .claude-plugin/marketplace.json)
for url in $urls; do
  commit=$(git ls-remote "$url" HEAD | cut -f1)
  [ -n "$commit" ] || { echo "atualizar: não li $url; nada foi enviado." >&2; exit 1; }
  nome=$(basename "$url" .git)
  novo=$(jq --arg n "$nome" --arg c "$commit" '.commits[$n] = $c' <<<"$novo")
done

printf '%s\n' "$novo" > versoes.json
resumo=$(jq -r '[.commits | to_entries[] | "\(.key) \(.value[0:7])"] | join(", ")' versoes.json)
git add versoes.json
git commit -qm "Atualizar skills: $resumo"
git push -q origin main
echo "atualizar: enviado ($resumo). Vale para sessão aberta daqui em diante."
