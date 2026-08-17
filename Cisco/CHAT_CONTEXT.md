# Chat context - Cisco / Borda Speed

Use este contexto quando o assunto for a borda Cisco da Speed Internet.

Escopo:

- Cisco ASR.
- BGP IVI/UNIR.
- Prefixos anunciados.
- ACL de acesso administrativo.
- SSH da borda.
- VLANs, PPPoE, CGNAT, rotas e interfaces.

Regras:

1. Comecar com auditoria read-only.
2. Salvar evidencias sanitizadas em `docs/network/audits/`.
3. Fazer backup/export antes de alteracao.
4. Separar comandos de consulta dos comandos de mudanca.
5. Nao misturar troubleshooting de Zabbix/Grafana aqui, exceto quando for rota, VLAN, NAT ou ACL da borda.

