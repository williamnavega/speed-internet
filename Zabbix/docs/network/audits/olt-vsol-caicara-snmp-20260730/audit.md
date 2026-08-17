# Auditoria SNMP - OLT Vsol Caicara

Data local: 2026-07-30 13:13 America/Bahia

Escopo:
- Host Zabbix `OLT Vsol Caicara`.
- IP/interface SNMP `10.255.255.10:161`.
- Diagnostico e correcao controlada de SNMP.

## Estado inicial

Zabbix:
- Hostid: `10695`.
- Host ativo.
- Interface SNMP: `10.255.255.10:161`.
- Templates: `ICMP Ping`, `Next EPON VSOL`, `NEX_VSOL_EPON_V1.1`, `UP-ISP-Modulo SNMP Generico v1.0.2`.
- `Disponibilidade do SNMP`: indisponivel.
- Erro: timeout em `10.255.255.10:161`.
- ICMP: up, sem perda no momento da leitura.

Cisco:
- Rota connected para `10.255.255.0/24` via `Port-channel3.103`.
- CEF attached para `10.255.255.10`.
- ARP presente para `10.255.255.10`.
- `Port-channel3.103` sem ACL inbound/outbound.

OLT:
- Hostname observado: `OLT_Caicara`.
- IP de gerencia: `10.255.255.10/24`.
- Gateway: `10.255.255.1`.
- SNMP configurado como iniciado.
- Community RO/RW configuradas.
- ACL local de acesso SNMP permissiva.

## Diagnostico

Nao ha evidencia de bloqueio Cisco. A OLT responde a ICMP e gerencia TCP, mas o processo SNMP nao responde ao Zabbix. O sintoma e compatível com SNMP travado na propria OLT.

## Plano

Executar toggle somente do servico SNMP, sem alterar community, usuario, VLAN, IP, porta ou ACL. Rollback registrado em `.codex/backups/20260730-131330-caicara-snmp-toggle/MANIFEST.md`.

## Acao executada

Foi tentado `no snmp-server start`, mas o firmware informou comando desconhecido.

Em seguida foi executado `snmp-server start`, que deixou a disponibilidade SNMP verde temporariamente, mas a checagem seguinte voltou para timeout.

Durante consulta de ajuda do firmware, o comando `no snmp-server` foi aceito/executado. Isso foi tratado como reset do servico SNMP e o rollback foi aplicado imediatamente:

- community read-only restaurada;
- community read-write restaurada;
- parametros de notify restaurados;
- SNMP iniciado novamente.

Nao foram alterados:

- usuario;
- senha;
- VLAN;
- IP;
- gateway;
- porta de gerencia;
- porta SNMP;
- ACL Cisco;
- templates Zabbix.

Nenhum `write`/salvamento persistente foi executado por Codex.

## Validacao final

Zabbix host list:

- `10.255.255.10:161` passou a exibir SNMP disponivel.
- Campo de informacao: sem erro.
- Revalidacao apos aproximadamente 30 segundos manteve SNMP disponivel.

Zabbix Dados recentes:

- `Disponibilidade do SNMP`: `disponivel (1)`, ultima checagem recente.
- `ICMP ping`: `Up (1)`.
- `Interface GE0/5(): Bits sent`: ultima checagem recente.
- `Interface GE0/5(): Operational status`: ultima checagem recente.

Observacao:

- Alguns itens de trafego podem aguardar o ciclo normal de intervalo do Zabbix para atualizar todos os sentidos/counters. Os itens verificados possuem intervalo de ate 3 minutos.

## Resultado

SNMP da OLT Vsol Caicara voltou a responder no Zabbix apos reset controlado do servico SNMP na OLT e restauracao imediata da configuracao SNMP observada.
