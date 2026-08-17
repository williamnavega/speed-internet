Mudanca: adicionar terceiro membro 10G ao Port-channel3 Cisco <-> Datacom, total 30G
Data: 2026-07-04 20:15 BRT

Pre-check:
- Cisco Port-channel3 estava com Te0/3/0 e Te0/1/0 bundled, BW 20G.
- Cisco Te0/2/0 estava up/up, sem IP e sem subinterfaces ativas, descricao Unir_Telecom.
- Datacom SW-CORE-SPEEDNET ja estava com lag 1 contendo ten-gigabit-ethernet-1/1/1, 1/1/2 e 1/1/3 em mode active.

Comando aplicado no Cisco:
configure terminal
 interface TenGigabitEthernet0/2/0
  description DATACOM_AGG_MEMBER_3
  no ip address
  channel-group 3 mode active
 exit
end

Validacao Cisco:
- EtherChannel summary: Po3(RU) LACP com Te0/3/0(bndl), Te0/1/0(bndl), Te0/2/0(bndl).
- Port-channel3 BW: 30000000 Kbit/sec.
- BGP UNIR IPv4 45.184.112.61 permaneceu estabelecido.
- BGP UNIR IPv6 2804:63FC::25 permaneceu estabelecido.
- Ping para 45.184.112.61: 20/20, min/avg/max = 2/2/3 ms.
- write memory executado com [OK].

Delta Cisco de 20s antes de salvar:
- Te0/1/0 input 3.245G, output 2.534G
- Te0/2/0 input 3.164G, output 3.290G
- Te0/3/0 input 3.350G, output 3.900G

Validacao Datacom:
- lag-1 com ten-gigabit-ethernet-1/1/1, 1/1/2 e 1/1/3 active/active, collecting/distributing.
- Utilizacao final:
  - 1/1/1 L2 RX 2.4G, L2 TX 2.8G
  - 1/1/2 L2 RX 3.3G, L2 TX 3.0G
  - 1/1/3 L2 RX 3.7G, L2 TX 3.6G

Rollback Cisco:
configure terminal
 interface TenGigabitEthernet0/2/0
  no channel-group 3
  description Unir_Telecom
  no ip address
 exit
end
write memory
