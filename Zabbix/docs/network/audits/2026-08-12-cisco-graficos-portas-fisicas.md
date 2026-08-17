# Auditoria - Graficos das portas fisicas Cisco

Data: 2026-08-12  
Dashboard: `SPEED NOC - Visao Geral Cisco`  
UID: `speed-noc-visao-geral`

## Resultado

- Dashboard atualizada da versao 75 para a versao 76.
- Os 35 paineis anteriores foram preservados.
- Foi adicionada no rodape a secao `PORTAS FISICAS CISCO - CONSUMO RX/TX`.
- A secao possui cinco graficos, um por interface fisica coletada.
- Cada grafico mostra RX, TX, valor atual e maximo do periodo.

## Interfaces publicadas

| Interface | Identificacao | Estado observado |
|---|---|---|
| Te0/1/0 | Datacom LACP membro 2 | RX/TX com trafego |
| Te0/2/0 | Datacom LACP membro 3 | RX/TX com trafego |
| Te0/3/0 | Datacom LACP membro 1 | RX/TX com trafego |
| Gi0 | Interface fisica | RX/TX zerados |
| Gi0/0/1 | Interface fisica | RX/TX zerados |

Os valores zerados das interfaces Gigabit sao dados reais do Zabbix e foram mantidos sem substituicao por valores artificiais.

## Escopo

- Foram considerados como portas fisicas apenas `Gi0`, `Gi0/0/1` e as tres interfaces `Te`.
- As subinterfaces `Po3.<VLAN>` nao foram duplicadas nesta secao porque representam VLANs logicas e ja possuem tratamento proprio na dashboard.
- Nenhuma configuracao do Cisco, do SNMP ou do Zabbix foi alterada.

## Validacoes

- API Grafana/Zabbix: 10 de 10 consultas RX/TX retornaram series com pontos e sem erro.
- Dashboard: 41 paineis totais e nenhuma colisao de grade.
- Validacao visual como operador em 1600x1000 e 1280x800.
- Os cinco titulos e as dez legendas RX/TX foram encontrados nos dois viewports.
- Titulos, valores, escalas e legendas permaneceram legiveis.

## Evidencias

- `docs/network/audits/evidence/2026-08-12-cisco-portas-v76-desktop.png`
- `docs/network/audits/evidence/2026-08-12-cisco-portas-v76-compact.png`

## Rollback

Backup integral e manifesto:

`.codex/backups/20260812-090303-cisco-portas-fisicas-v75/`

Restaurar o objeto `dashboard` do arquivo `speed-noc-visao-geral-v75.json` pela API do Grafana com `overwrite=true`, conforme o `MANIFEST.md`.
