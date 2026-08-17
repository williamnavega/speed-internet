# Speed.Internet

Projeto oficial para organizacao operacional da Speed Internet no Codex.

Use uma subpasta por assunto/equipamento:

- `Cisco/`: borda Cisco ASR, BGP, VLANs, ACL, SSH, PPPoE e auditorias da borda.
- `Zabbix/`: servidor Zabbix, interface web, agent/server, logs, templates e NOC.
- `Grafana/`: Grafana, dashboards, datasources, alertas e paineis.

Regra de uso:

1. Nao misturar auditoria da borda Cisco com Zabbix ou Grafana.
2. Nao salvar senha, token ou chave em README, docs ou arquivo versionavel.
3. Credenciais e chaves devem ficar apenas em `.codex/private/` ou cofre local equivalente.
4. Toda auditoria de rede deve salvar evidencias sanitizadas em `docs/network/audits/`.
5. Toda mudanca deve ter backup/export antes, plano de rollback e validacao objetiva depois.

