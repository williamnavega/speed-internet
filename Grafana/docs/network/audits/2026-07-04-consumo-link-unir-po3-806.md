# Grafana Speed - consumo link UNIR em Po3.806

Status: correcao aplicada e validada

Data: 2026-07-04

## Escopo

Corrigir o consumo do link UNIR no Grafana da Speed apos troca de porta/interface.

## Ambiente

- Grafana: `http://191.227.132.5:3000`
- Versao Grafana observada: `11.6.0`
- Datasource: `Zabbix`
- Host Zabbix usado nos targets: `CISCO`
- Grupo Zabbix usado nos targets: `CE`

## Backup

Backup/export JSON antes da alteracao:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\.codex\backups\20260704-205141-grafana-speed-unir-link`

Backup da documentacao antes deste registro:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\.codex\backups\20260704-205727-doc-grafana-speed-unir-link-audit`

## Evidencia read-only antes da mudanca

No Cisco, a interface antiga do link UNIR estava fora de uso:

- `Te0/2/0.806`: `deleted/down`

A interface operacional atual do link UNIR foi confirmada como:

- `Port-channel3.806`
- Descricao: `VLAN806 - Link operadora via agregacao Speed`
- IPv4 BGP peer UNIR: `45.184.112.61` estabelecido
- IPv6 BGP peer UNIR: `2804:63FC::25` estabelecido

## Correcao aplicada

Targets antigos substituidos:

- `Interface Te0/2/0.806(Unir_Telecom): Bytes In`
- `Interface Te0/2/0.806(Unir_Telecom): Bytes Out`
- `Interface Te0/2/0.806(Unir_Telecom): Operational status`

Targets novos:

- `Interface Po3.806(VLAN806 - Link operadora via agregacao Speed): Bytes In`
- `Interface Po3.806(VLAN806 - Link operadora via agregacao Speed): Bytes Out`
- `Interface Po3.806(VLAN806 - Link operadora via agregacao Speed): Operational status`

Dashboards alterados:

- `SPEED INTERNET`, UID `ARFBDq1aqwe`, versao `38`
- `SPEED NOC - Visao Geral Cisco`, UID `speed-noc-visao-geral`, versao `45`

## Validacao

Validacao por API Grafana:

- Dashboard `SPEED INTERNET`: `0` referencias restantes a `Te0/2/0.806(Unir_Telecom)`.
- Dashboard `SPEED NOC - Visao Geral Cisco`: `0` referencias restantes a `Te0/2/0.806(Unir_Telecom)`.
- Item novo `Bytes In`: retornou `1` frame.
- Item novo `Bytes Out`: retornou `1` frame.
- Item novo `Operational status`: retornou `1` frame.

Validacao visual:

- Dashboard aberto no Chrome: `SPEED INTERNET`.
- Painel `Unir_Telecom` carregou com series `DOWNLOAD` e `UPLOAD`.
- Valores observados no painel em `Last 30 minutes`:
  - `DOWNLOAD`: ultimo valor aproximado `8.10 Gb/s`.
  - `UPLOAD`: ultimo valor aproximado `1.11 Gb/s`.
- A tela nao exibiu a interface antiga `Te0/2/0.806`.

## Rollback

Para rollback, restaurar os JSONs exportados no backup:

1. Abrir o arquivo JSON do dashboard desejado no backup.
2. Reimportar pelo endpoint/API do Grafana ou pela UI com `overwrite=true`.
3. Confirmar que a versao do dashboard voltou ao estado anterior:
   - `SPEED INTERNET`: versao anterior `37`.
   - `SPEED NOC - Visao Geral Cisco`: versao anterior `43`.

## Observacoes

- Nenhuma credencial foi registrada neste documento.
- Nao houve alteracao em Cisco, BGP, Zabbix, banco, datasource ou servicos.
- A mudanca foi restrita aos dashboards Grafana.
