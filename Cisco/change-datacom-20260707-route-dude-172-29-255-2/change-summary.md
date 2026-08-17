Mudanca aplicada no Datacom SW-CORE-SPEEDNET
Data: 2026-07-07

Objetivo:
Permitir que o Dude/monitoramento 172.29.255.2 alcance/pingue o Datacom, usando o P2P GERENCIA VLAN 701 entre Datacom e Cisco.

Contexto validado:
- Datacom interface l3 GERENCIA:
  lower-layer-if vlan 701
  ipv4 address 172.22.250.2/30
- Cisco no P2P GERENCIA:
  Port-channel3.701 = 172.22.250.1/30
- Ping Datacom -> Cisco 172.22.250.1 antes da rota: OK, 5/5.
- Ping Datacom -> Dude 172.29.255.2 antes da rota: falhou, 0/5.

Rota aplicada no Datacom:
router static
 address-family ipv4
  172.29.255.2/32 next-hop 172.22.250.1
 !
!
commit

Comentario operacional:
- Rota host do Dude/monitoramento.
- Destino monitorado: 172.29.255.2/32.
- Next-hop: Cisco no P2P GERENCIA VLAN 701, IP 172.22.250.1.
- IP local do Datacom na GERENCIA: 172.22.250.2/30.
- Motivo: permitir retorno/ping do Dude para o Datacom via enlace GERENCIA.

Observacao:
- O DmOS nao apresentou campo nativo de description/comment para essa rota estatica.
- No contexto da rota, as opcoes disponiveis foram administrative-distance, administrative-status, interface e metric.
- Portanto o comentario foi registrado neste resumo operacional, sem alterar administrative-status da rota.

Validacao:
- show running-config | include 172.29.255.2:
  172.29.255.2/32 next-hop 172.22.250.1
- Ping Datacom -> 172.29.255.2 apos a rota:
  5 packets transmitted, 5 received, 0% packet loss
  rtt min/avg/max = 1.368/1.574/1.678 ms

Rollback:
config
 router static
  address-family ipv4
   no 172.29.255.2/32 next-hop 172.22.250.1
 commit
