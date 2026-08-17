# Melhoria dos paineis PPPoE - Speed NOC

## Escopo

- Dashboard: `SPEED NOC - Visao Geral Cisco`
- UID: `speed-noc-visao-geral`
- Versao inicial: 68
- Versao publicada: 72
- Fonte: item Zabbix `Clientes Onlines`

## Causa

O painel historico usava unidade `bps`, embora o item representasse quantidade de clientes. Isso fazia aproximadamente 4.160 sessoes aparecerem como `4.16 kb/s`. A descricao tambem havia sido copiada do painel de operadoras.

## Alteracoes

- Card superior PPPoE com unidade inteira localizada, sem abreviacao de trafego.
- Painel `SESSOES PPPoE ONLINE` com agrupamento de cinco minutos pelo ultimo valor, eixo de sessoes, horarios, atual, minimo e maximo.
- Painel `QUEDAS PPPoE POR HORARIO` em barras vermelhas.
- Quedas calculadas por `groupBy(5m, last)`, `delta()`, remocao dos aumentos e inversao das perdas para valores positivos.
- Legenda de quedas com total e maior perda do periodo.

## Validacao

- Consulta real de tres horas retornou sessoes entre 4.154 e 4.164 durante a validacao.
- Serie de quedas retornou somente valores maiores ou iguais a zero, pico de 5 e total variavel conforme a janela.
- Dashboard v72 reaberta pela rota operacional autenticada em viewport 1600x900.
- Titulos, horarios, card inteiro, legenda e barras foram confirmados visualmente.
- Evidencia: `evidence/2026-08-04-pppoe-panels-v72.png`.

## Backup e rollback

Backup anterior: `.codex/backups/20260804-182836-pppoe-drop-panels-v68/`.

Para rollback, publicar o objeto `dashboard` do arquivo `speed-noc-visao-geral-v68.json` com `overwrite=true` e recarregar a rota operacional.

Nenhuma configuracao do Cisco ou item do Zabbix foi alterada.
