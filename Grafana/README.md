# Grafana - Speed.Internet

Pasta exclusiva para Grafana da Speed Internet.

Usar esta pasta para:

- Dashboards.
- Datasources.
- Alertas.
- Paineis NOC.
- Evidencias de acesso e auditoria.
- Backups/export JSON de dashboards.

Nao misturar configuracao de Grafana com Zabbix ou borda Cisco, salvo quando documentar integracao entre Grafana e datasource Zabbix.

## Auditorias recentes

- `docs/network/audits/2026-07-04-consumo-link-unir-po3-806.md`: corrigido o consumo do link UNIR nos dashboards `SPEED INTERNET` e `SPEED NOC - Visao Geral Cisco`, trocando a fonte antiga `Te0/2/0.806(Unir_Telecom)` pela interface atual `Po3.806(VLAN806 - Link operadora via agregacao Speed)`. Backup/export JSON salvo antes da alteracao e validacao feita por API Grafana, datasource Zabbix e Chrome.
