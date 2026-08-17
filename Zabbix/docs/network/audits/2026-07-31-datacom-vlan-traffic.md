# Auditoria de trafego por VLAN no Datacom

## Escopo

- Host Zabbix: `SW-DATACOM - CORE SPEEDNET`
- Equipamento identificado: Datacom DM4270 24XS+3CX, DmOS 11.4.0
- Metodo: consultas Zabbix/Grafana e sondas SNMP somente leitura
- Credenciais e comunidade SNMP: nao registradas

## Resultado

O host esta ativo e a interface SNMP do Zabbix esta disponivel. A descoberta atual usa IF-MIB e coleta contadores das interfaces fisicas e do LAG. Nao existem interfaces VLAN/SVI com contadores de octetos na descoberta atual.

A tabela padrao Q-BRIDGE-MIB consultada nao retornou nomes nem contadores por VLAN. O equipamento suporta a MIB proprietaria `DMOS-USER-DEFINED-COUNTERS`, raiz numerica `1.3.6.1.4.1.3709.3.6.9`, mas a tabela retornou vazia. Portanto, ainda nao ha contadores ingress/egress definidos no switch.

Foi criado no Zabbix o item mestre `DmOS VLAN counters: raw table` (`dmos.vlan.counters.raw`) para coletar essa tabela assim que os contadores forem configurados no Datacom. O item nao produz estimativas e nao foi ligado a paineis enquanto a origem estiver vazia.

## Identificacao disponivel

- Caicara: VLAN 103, confirmada na planilha de alocacao.
- Tamandua: porta fisica identificada no IF-MIB, mas o ID da VLAN nao foi confirmado na configuracao do switch.

## Bloqueio para concluir

E necessario acesso administrativo ao Datacom para listar a configuracao real das VLANs e criar dois contadores por VLAN, ingress e egress, do tipo `octets`. Depois disso, o Zabbix pode descobrir a tabela proprietaria e o Grafana pode exibir RX/TX separados por nome.

Nenhum grafico por VLAN foi publicado com base em divisao estimada do trafego de porta.

## Referencias

- Datacom, monitoramento DmOS com Zabbix e Grafana: https://datacom.com.br/m/blog/98/monitoramento-dos-equipamentos-dmos-via-zabbix-e-grafana
- Datacom DmOS datasheet, suporte a contadores por VLAN e MIB de contadores definidos pelo usuario: https://datacom.com.br/uploads/page/file/d318322c1b3e7ecb273aa48feb190ee8.pdf
- Zabbix, descoberta de interfaces de rede por SNMP: https://www.zabbix.com/documentation/8.0/en/manual/discovery/low_level_discovery/examples/network_interfaces

## Rollback

Remover o item Zabbix de ID `60318`. Nenhuma configuracao do Datacom, VLAN ou porta foi alterada.
