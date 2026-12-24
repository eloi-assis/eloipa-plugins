# eloipa-plugins

Marketplace `eloipa-plugins` de plugins do Claude Code. O catálogo está em `.claude-plugin/marketplace.json`; cada plugin mora no repositório dele (o `parco-painel`, na pasta `painel/` do repositório do parco; o `atualizar-skills`, aqui).

| Plugin | Repositório | O que faz |
|---|---|---|
| `parco` | [eloi-assis/parco](https://github.com/eloi-assis/parco) | Economia de tokens: regras de trabalho enxuto e um aparador da saída do Bash |
| `parco-painel` | [eloi-assis/parco](https://github.com/eloi-assis/parco/tree/main/painel), pasta `painel/` | Faixa com o custo da sessão, aviso quando o parco corta uma saída e lembrete de `/compact` |
| `esteira` | [eloi-assis/esteira](https://github.com/eloi-assis/esteira) | Processo para produto, código e manutenção |
| `atualizar-skills` | este, pasta `atualizar-skills/` | Força a conta a buscar a versão mais nova quando o dono pede |

## Instalar

Em todas as sessões da conta, nuvem incluída: em claude.ai/customize/plugins, **Add → Add marketplace** → `eloi-assis/eloipa-plugins`, e ligue os plugins em claude.ai/customize/plugins/yours. Depois, abra uma sessão nova.

Só num computador:

    /plugin marketplace add eloi-assis/eloipa-plugins
    /plugin install parco@eloipa-plugins
    /plugin install parco-painel@eloipa-plugins
    /plugin install esteira@eloipa-plugins

Uma cópia instalada no computador tem precedência sobre a da conta. Use uma das duas.

## Atualizar

Peça "atualizar skills" numa sessão com o plugin `atualizar-skills`, ou rode `./atualizar.sh` no `main` deste repositório. Ele grava em `versoes.json` o commit atual de cada plugin e envia: com "Sync automatically" ligado, a conta relê os plugins a cada commit daqui, e não a cada commit no parco ou na esteira (medido em 22 e 24/12/2026). A versão nova vale em sessão nova.

Cada plugin é baixado do repositório dele. Sem "Sync automatically", use "Check for updates" no marketplace. No computador, `/plugin marketplace update eloipa-plugins`. O `parco` e o `parco-painel` só atualizam quando o `version` do `plugin.json` de cada um muda; a `esteira` não tem `version`, então cada commit é uma versão nova.

## Acrescentar um plugin

1. O repositório do plugin precisa ser público e ter `.claude-plugin/plugin.json` com um `name` em kebab-case, na raiz ou numa pasta.
2. Acrescente uma entrada em `plugins`, com o mesmo `name` do `plugin.json` e `"source": { "source": "github", "repo": "eloi-assis/<repo>" }`; para um plugin numa pasta, `"source": { "source": "git-subdir", "url": "https://github.com/eloi-assis/<repo>.git", "path": "<pasta>" }`.
3. Rode `claude plugin validate .` antes de enviar.
