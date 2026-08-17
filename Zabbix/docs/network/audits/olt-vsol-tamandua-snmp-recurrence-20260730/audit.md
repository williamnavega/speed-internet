# Auditoria read-only - recorrencia SNMP Tamandua

Data local: 2026-07-30 13:25 America/Bahia

Escopo:
- Host Zabbix `OLT Vsol Tamandua`.
- Interface SNMP `172.16.20.2:161`.
- Validacao read-only apos operador informar nova falha SNMP.

## Resultado observado

Na primeira validacao do Zabbix:

- Host encontrado: `OLT Vsol Tamandua`.
- Interface: `172.16.20.2:161`.
- Disponibilidade SNMP: disponivel.
- Informacao: sem erro.

Apos aguardar aproximadamente 30 segundos e recarregar:

- Disponibilidade SNMP permaneceu disponivel.
- Informacao permaneceu sem erro.

## Dados recentes

Itens observados com coleta recente:

- `Disponibilidade do SNMP`: `disponivel (1)`, ultima checagem recente.
- `ICMP ping`: `Up (1)`.
- `Interface GE0/1(): Bits received`: ultima checagem em segundos, valor observado `156.5 Mbps`.
- `Interface GE0/1(): Bits sent`: ultima checagem em segundos, valor observado `9.64 Mbps`.
- `Interface GE0/1(): Operational status`: ultima checagem em segundos, valor `1`.

## Conclusao

No momento da auditoria, a falha informada ja havia recuperado e nao havia erro ativo no Zabbix. Por esse motivo, nenhuma alteracao foi aplicada na OLT.

O comportamento indica instabilidade/intermitencia do processo SNMP ou do polling, semelhante ao sintoma observado em outras OLTs VSOL. Se voltar a cair, o proximo passo seguro e repetir o procedimento controlado usado no Caicara: backup/rollback, reset do servico SNMP da OLT e validacao no Zabbix.

## Pendencia operacional

Monitorar por alguns ciclos de coleta. Se o host alternar entre disponivel/indisponivel, avaliar uma janela para reset controlado do servico SNMP ou reboot da OLT, conforme impacto operacional.
