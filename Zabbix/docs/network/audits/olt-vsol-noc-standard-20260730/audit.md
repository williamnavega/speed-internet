# Auditoria - Padronizacao NOC dos dashboards OLT VSOL

Data/hora: 2026-07-30 14:38 America/Bahia

Escopo: padronizar dashboards Grafana das OLTs VSOL da Speed Internet com recursos operacionais de NOC, usando dados reais do Zabbix.

## Dashboards alterados

| Dashboard | UID | Tipo | Versao antes | Versao depois | Paineis finais |
| --- | --- | --- | ---: | ---: | ---: |
| OLT Vsol Alianca | `x41x4yUnz` | VSOL EPON | 19 | 20 | 13 |
| OLT Vsol Caicara | `x41x4yUnzacar` | VSOL EPON | 3 | 4 | 13 |
| OLT Vsol Coracao de Maria | `x41x4yUnzacarasdeee` | VSOL EPON | 15 | 16 | 13 |
| OLT Vsol Tamandua | `x41x4yUnzaseeee` | VSOL EPON | 9 | 10 | 13 |
| OLT Vsol Sao Roque | `x41x4yUnzGPONasdss` | VSOL GPON | 7 | 8 | 10 |
| OLT Vsol Umburanas - Malhador - R. do Peixe | `x41x4yUnzGPON` | VSOL GPON | 7 | 8 | 10 |

## Dashboards inventariados e nao alterados

- `OLT Cianet Trapia`: estrutura e fontes diferentes.
- `OLTFiberhome.`: estrutura e fontes diferentes.

Motivo: os dois nao compartilham o mesmo template VSOL/variavel e precisam de padronizacao propria para evitar quebra de dashboard operacional.

## Backup

Backup criado antes da alteracao:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260730-143300-olt-vsol-noc-standard\`

Para cada dashboard alterado:

- `before-dashboard-api.json`
- `after-candidate-dashboard.json`
- `after-save-dashboard-api.json`

Arquivo de validacao sanitizada:

- `validation-final-sanitized.json`

## Padrao EPON aplicado

Paineis finais:

- `Consolidado Total`
- `Monitoramento Geral`
- `Uptime`
- `Tráfego Total RX/TX`
- `Tráfego Interfaces RX`
- `Tráfego Interfaces TX`
- `ONUs Autorizadas por PON`
- `ONUs Onlines por PON`
- `ONUs Offline por PON`
- `Tabela de Potencias`
- `ONUs Online/Offline - Tendência`
- `Temperatura - Histórico`
- `Saúde ICMP/SNMP`

Filtros principais:

- Trafego RX: `/Bits received/`
- Trafego TX: `/Bits sent/`
- ONUs online/offline/autorizadas: `/Onlines/`, `/Offlines/`, `/Autorizadas/`
- Temperatura: `Temperatura`
- Saude: `ICMP ping` e `Disponibilidade do SNMP`
- Potencias: `/Potencia Rx/`

## Padrao GPON aplicado

Paineis finais:

- `Monitoramento Geral`
- `Uptime`
- `Saúde ICMP`
- `Tráfego Total RX/TX`
- `Tráfego Uplink GE RX/TX`
- `Tráfego PON GPON RX/TX`
- `Temperatura - Histórico`
- `Status ONUs - Tendência`
- `Status das PONs`
- `Sinal RX ONU`

Filtros principais:

- Trafego total: `/Bits received/` e `/Bits sent/`
- Uplink GE: `/Interface GE.*Bits received/` e `/Interface GE.*Bits sent/`
- PON GPON: `/Interface GPON.*Bits received/` e `/Interface GPON.*Bits sent/`
- Temperatura: `Temperatura`
- Uptime: `Uptime`
- Saude: `ICMP ping`
- Status: `/Status/`

## Validacao

Validacao via API oficial Grafana/Zabbix:

- 6 dashboards VSOL foram consultados apos salvar.
- Todos os dashboards alterados retornaram nova versao.
- Todos os paineis finais com targets Zabbix retornaram pelo menos uma serie.
- Nenhum painel validado ficou com zero serie.

Validacao visual:

- O dashboard Tamandua foi aberto pela URL operacional durante a auditoria inicial.
- A validacao visual automatizada completa depois da padronizacao ficou limitada por instabilidade/timeout da automacao de navegador com o Grafana. A validacao funcional final foi feita pela API oficial Grafana/Zabbix, que confirmou versao, paineis e series retornadas.

## Rollback

Para reverter qualquer dashboard:

1. Abrir o diretorio do UID correspondente dentro do backup.
2. Restaurar `before-dashboard-api.json` via Grafana API ou UI de importacao/JSON model com `overwrite`.
3. Reabrir a URL operacional e confirmar a versao anterior.

## Segredos

Nenhuma credencial real foi salva no projeto, nos backups, na auditoria ou na validacao sanitizada.
