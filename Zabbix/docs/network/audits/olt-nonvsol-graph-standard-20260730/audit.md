# Auditoria - Padronizacao dos graficos OLT nao-VSOL

Data/hora: 2026-07-30 16:12 America/Bahia

Escopo: padronizar os graficos dos dashboards OLT que ficaram fora do padrao VSOL anterior, mantendo somente dados reais retornados pelo Grafana/Zabbix.

## Dashboards alterados

| Dashboard | UID | Versao antes | Versao depois | Paineis finais |
| --- | --- | ---: | ---: | ---: |
| OLT Cianet Trapia | `IQlzPxGVCIANET` | 13 | 14 | 7 |
| OLTFiberhome. | `swmkrb4011` | 9 | 10 | 16 |

## Backup

Backup criado antes da alteracao:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260730-160800-olt-nonvsol-graph-standard\`

Para cada UID:

- `before-dashboard-api.json`
- `after-candidate-dashboard.json`
- `after-save-dashboard-api.json`

Validacao:

- `validation-final-sanitized.json`

## Padrao Cianet aplicado

O host `OLT Cianet Trapia` no Zabbix retornou apenas itens de disponibilidade ICMP/SNMP. CPU, RAM, temperatura, uptime e itens PON/ONU antigos nao retornaram series.

Paineis finais:

- `Saúde ICMP/SNMP`
- `Latência / Perda ICMP`
- `Status SW OLT SFP1`
- `Tráfego SW OLT SFP1 RX/TX`
- `Erros/Descartes SFP1`
- `ICMP - Histórico`
- `Itens reais coletando`

Dados usados:

- OLT: `ICMP ping`, `ICMP loss`, `ICMP response time`, `SNMP agent availability`.
- Switch: interface real `sfp1` com bits RX/TX, status, erros e descartes.

Paineis antigos que apontavam para host errado ou item sem serie foram substituidos por paineis com dados reais.

## Padrao Fiberhome aplicado

Paineis finais:

- `CPU Controle`
- `FAN / Ventilação`
- `Latência ICMP`
- `Temperatura`
- `ONUs Online`
- `ONUs Offline`
- `Tráfego PON Total RX/TX`
- `Tráfego PON RX por Porta`
- `Tráfego PON TX por Porta`
- `Temperatura - Histórico`
- `Latência - Histórico`
- `Temperatura por Interface/PON`
- `ONUs Online por PON`
- `ONUs Offline por PON`
- `Óptica Uplink SFP`
- `Erros SFP RX/TX`

Dados usados:

- Hardware: CPU controle, fan, temperatura.
- ICMP: latencia historica.
- PON: banda RX/TX por porta e total agregado.
- ONUs: online/offline por PON.
- Optica: uplink SFP, potencia, temperatura, corrente/voltagem quando coletados.
- Erros: erros SFP RX/TX.

## Validacao

Validacao final via Grafana/Zabbix API:

- `OLT Cianet Trapia`: versao 14, 7 paineis, nenhum painel final com zero serie.
- `OLTFiberhome.`: versao 10, 16 paineis, nenhum painel final com zero serie.

Nao foram salvos segredos nos arquivos de backup, auditoria ou validacao.

## Rollback

Para reverter qualquer dashboard:

1. Abrir a pasta do UID em `.codex\backups\20260730-160800-olt-nonvsol-graph-standard`.
2. Restaurar `before-dashboard-api.json` via Grafana API ou UI de importacao/JSON model com `overwrite`.
3. Reabrir a URL operacional e confirmar que a versao anterior voltou.

## Observacoes

- Os dashboards VSOL ja tinham sido padronizados na auditoria anterior `olt-vsol-noc-standard-20260730`.
- Esta rodada focou os graficos restantes, sem alterar equipamento, Zabbix host, template, trigger ou SNMP.
