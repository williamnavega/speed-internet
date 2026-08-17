# Chat context - Zabbix Speed

Use este contexto quando o assunto for o Zabbix da Speed Internet.

Escopo:

- Acesso web do Zabbix.
- Servicos Zabbix server/agent.
- Banco de dados do Zabbix.
- Apache/Nginx/PHP.
- Templates, hosts, triggers, discovery e NOC.
- Portas 80, 443, 22, 10050 e 10051.

Referencia sanitizada:

- URL web validada: `http://191.227.132.5/zabbix/`.
- Servidor direto na VLAN publica: `191.227.132.5`.
- Gateway Cisco da VLAN: `191.227.132.4/31`.

Regras:

1. Nao salvar credenciais reais neste arquivo.
2. Validar primeiro acesso HTTP/HTTPS e portas.
3. Se houver SSH valido, checar servicos, logs, disco, memoria e banco.
4. Salvar auditorias sanitizadas em `docs/network/audits/`.
5. Usar Cisco apenas para validar rota/VLAN/ACL quando necessario.

