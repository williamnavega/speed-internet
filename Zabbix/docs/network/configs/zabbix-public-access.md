# Zabbix - acesso publico direto

Status: auditoria sanitizada

Resumo:

- VLAN Cisco associada ao Zabbix: `Port-channel3.465`.
- Gateway Cisco: `191.227.132.4/31`.
- Servidor Zabbix: `191.227.132.5`.
- URL web validada: `http://191.227.132.5/zabbix/`.
- Porta 80: aberta.
- Porta 443: fechada/no response no ultimo teste.
- Porta 22: aberta, mas credencial SSH testada nao autenticou.
- Porta 10050: aberta.
- Porta 10051: aberta.

Observacoes:

- A tela web retornou `SPEEDINTERNET: Zabbix`.
- Login web testado com credencial informada nao autenticou.
- Para verificar logs internos, sera necessario acesso SSH valido ao servidor.

Nao registrar senha real neste arquivo.

