# Grafana - VLAN 431 GGC Google

Status: concluido

Escopo: adicionar o grafico da VLAN 431/GGC Google junto aos graficos de operadoras no Grafana da Speed.

## Dashboard

- Grafana: `http://191.227.132.5:3000`
- Dashboard: `SPEED NOC - Visao Geral Cisco`
- UID: `speed-noc-visao-geral`
- Versao antes da alteracao: `49`
- Versao apos a alteracao: `50`
- Datasource: `Zabbix` (`ZAi15MJ4z`)
- Grupo Zabbix usado pelos paineis: `CE`
- Host Zabbix usado pelos paineis: `CISCO`

## Series reais identificadas

- `Interface Po3.431(SERLINK-BGP-VLAN431): Bytes In`
- `Interface Po3.431(SERLINK-BGP-VLAN431): Bytes Out`
- `Interface Po3.431(SERLINK-BGP-VLAN431): Operational status`

## Alteracao aplicada

- Incluida a serie `Bytes In` da VLAN 431 nos paineis consolidados:
  - `4. Uso por operadora (%)`
  - `Operadoras - trafego historico`
  - `Uso por operadora (%)`
- Criado o painel individual:
  - ID: `58`
  - Titulo: `GGC Google - VLAN 431 RX/TX`
  - Targets:
    - `A`: `Interface Po3.431(SERLINK-BGP-VLAN431): Bytes In`
    - `B`: `Interface Po3.431(SERLINK-BGP-VLAN431): Bytes Out`

## Evidencias de coleta

Validacao em 2026-07-25:

- `Bytes In`: amostragem real na janela, ultimo valor observado em torno de `453 Mb/s`.
- `Bytes Out`: amostragem real na janela, ultimo valor observado abaixo de `1 Kb/s`.
- `Operational status`: valor `1`.

Revalidacao em 2026-07-30:

- Dashboard permaneceu na versao `50`.
- Painel `GGC Google - VLAN 431 RX/TX` permaneceu no dashboard.
- `Bytes In`: `9` pontos nao nulos na ultima hora, ultimo valor `357798470`.
- `Bytes Out`: `9` pontos nao nulos na ultima hora, ultimo valor `182`.

## Evidencias visuais

- `grafana-vlan431-panel-ui.png`: painel em modo `viewPanel`, com canvas renderizado e series RX/TX visiveis.
- `grafana-operadoras-section-vlan431-ui.png`: dashboard completo aberto na UI.

## Backup e rollback

Backup:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260725-095231-vlan431-ggc-google-grafana`

Rollback:

1. Usar usuario autorizado no Grafana.
2. Restaurar `speed-noc-visao-geral-before-vlan431.json` via `POST /api/dashboards/db` com `overwrite=true`.
3. Validar que os paineis de operadoras voltaram a versao anterior.

## Seguranca

- Nenhuma credencial foi salva neste documento.
- Nenhum equipamento Cisco/OLT foi alterado nesta tarefa.
