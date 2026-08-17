# Chat context - Grafana Speed

Use este contexto quando o assunto for Grafana da Speed Internet.

Escopo:

- Acesso web do Grafana.
- Datasources.
- Dashboards.
- Alertas.
- Integracao com Zabbix ou outras fontes.
- Exports JSON e backups de paineis.

Regras:

1. Nao misturar configuracao de Grafana com Cisco ou Zabbix.
2. Quando o datasource for Zabbix, documentar a integracao sem expor senha/token.
3. Fazer backup/export JSON antes de alterar dashboard.
4. Validar visualmente dashboard e alertas quando aplicavel.
5. Salvar evidencias sanitizadas em `docs/network/audits/`.

