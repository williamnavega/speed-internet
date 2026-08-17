# Auditoria - Dashboard Grafana OLTs VSOL

Data/hora: 2026-07-30 14:08 America/Bahia

Escopo: melhorar o dashboard Grafana `OLT Vsol Tamandua` usado como visao das OLTs VSOL, corrigindo graficos sem dados e adicionando paineis operacionais com dados reais do Zabbix.

## Referencias

- Grafana: `http://191.227.132.5:3000/`
- Dashboard UID: `x41x4yUnzaseeee`
- Dashboard: `OLT Vsol Tamandua`
- Fonte de dados: `Zabbix`, tipo `alexanderzobnin-zabbix-datasource`, UID `ZAi15MJ4z`
- Variavel preservada: `$usuario`
- Host validado na UI: `OLT Vsol Tamandua`

## Backup e rollback

Backup criado antes da alteracao:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260730-134900-olt-vsol-grafana-dashboard\`

Arquivos principais:

- `dashboard-x41x4yUnzaseeee-ui-export-before.json`
- `dashboard-x41x4yUnzaseeee-api-before-save.json`
- `dashboard-x41x4yUnzaseeee-api-after-save-v2.json`
- `MANIFEST.md`

Rollback:

1. Abrir o Grafana.
2. Restaurar/importar o JSON original `dashboard-x41x4yUnzaseeee-api-before-save.json` ou `dashboard-x41x4yUnzaseeee-ui-export-before.json`.
3. Usar `overwrite` no dashboard UID `x41x4yUnzaseeee`.
4. Reabrir a URL do dashboard e validar que a versao anterior voltou.

## Estado anterior

- Dashboard tinha 10 paineis.
- `TRAFEGO RX PON` e `TRAFEGO TX PON` apareciam como `No data`.
- Os dois paineis de trafego PON estavam com filtro de item vazio.
- O painel `Trafego de Uplink` tinha consulta generica e tambem uma consulta presa em host antigo, nao na variavel `$usuario`.

## Validacao de itens reais

Consultas testadas pela API oficial do Grafana contra a fonte Zabbix:

- `/EPON.*Bits/`: 0 series. O template atual do host nao possui trafego por item EPON.
- `/Bits received/`: 8 series de interfaces GE.
- `/Bits sent/`: 8 series de interfaces GE.
- `/Onlines/`: 4 series por PON.
- `/Offlines/`: 4 series por PON.
- `/Autorizadas/`: 4 series por PON.
- `Temperatura`: 2 series.
- `ICMP ping`: 1 serie.
- `Disponibilidade do SNMP`: 1 serie.

Conclusao: a correcao nao deve usar `EPON.*Bits`; deve usar os itens reais de interface GE para trafego.

## Alteracoes aplicadas

Dashboard salvo no Grafana com sucesso:

- Versao antes da primeira gravacao API: 6.
- Versao intermediaria: 7.
- Versao final: 8.
- Total final de paineis: 13.

Paineis ajustados:

- `Tráfego Interfaces RX`
  - Painel ID 15.
  - Filtro: `/Bits received/`.
  - Host: `$usuario`.

- `Tráfego Interfaces TX`
  - Painel ID 16.
  - Filtro: `/Bits sent/`.
  - Host: `$usuario`.

- `Tráfego Total RX/TX`
  - Painel ID 5.
  - Filtros: `/Bits received/` e `/Bits sent/`.
  - Agregado com `sumSeries`.
  - Host: `$usuario`.

Paineis adicionados:

- `ONUs Online/Offline - Tendência`
  - Painel ID 17.
  - Filtros: `/Onlines/`, `/Offlines/`, `/Autorizadas/`.

- `Temperatura - Histórico`
  - Painel ID 18.
  - Filtro: `Temperatura`.

- `Saúde ICMP/SNMP`
  - Painel ID 19.
  - Filtros: `ICMP ping` e `Disponibilidade do SNMP`.

## Validacao pos-alteracao

- Dashboard reabriu pela URL operacional sem tela de login.
- API Grafana confirmou `status: success` no save.
- API Grafana confirmou versao final 8 e 13 paineis.
- Fonte Zabbix retornou series reais para todos os filtros usados na versao final.
- A validacao visual completa por rolagem foi limitada pela virtualizacao/rolagem da tabela grande do Grafana na automacao; a rota principal carregou normalmente, e a validacao dos dados dos paineis finais foi feita pela API oficial do Grafana/Zabbix.

## Segredos

Nenhuma credencial real foi salva neste relatorio, no backup ou em evidencia.
