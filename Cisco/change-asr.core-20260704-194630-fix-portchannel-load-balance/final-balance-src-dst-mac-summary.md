Atualizacao final - balanceamento Port-channel3 / Datacom LAG 1
Data: 2026-07-04 20:01 BRT

Sintoma:
- Datacom LAG 1 nao estava balanceado no sentido Cisco -> Datacom.
- Antes do ajuste final, Datacom mostrava ten-gigabit-ethernet-1/1/1 recebendo ~9.8G e ten-gigabit-ethernet-1/1/3 recebendo ~1.0G.
- No Cisco, delta de 20s tambem mostrava polarizacao: Te0/1/0 ~9.66G out e Te0/3/0 ~0.95G out.

Tentativas/analise:
- Hash src-dst-ip melhorou latencia, mas ainda polarizou trafego PPPoE/encapsulado.
- Hash src-dst-mixed-ip-port tambem nao resolveu.
- VLAN manual foi analisado com base na documentacao Cisco, mas o ASR recusou ativacao efetiva enquanto Port-channel3 esta com LACP active; IOS exibiu aviso para remover modo LACP dos membros. Nao foi feita conversao para LAG estatico por risco de queda com o Datacom.

Ajuste aplicado e salvo no Cisco:
configure terminal
 port-channel load-balance-hash-algo src-dst-mac
end
write memory

Estado final Cisco:
- Global LB Method: flow-based
- LB Algo type: Source Destination MAC
- Port-channel3: flow-based (Source Destination MAC)
- BGP IPv4 45.184.112.61 permaneceu estabelecido.
- BGP IPv4 186.226.183.113 permaneceu estabelecido.
- BGP IPv6 2804:63FC::25 permaneceu estabelecido.
- Ping para 45.184.112.61: 20/20, min/avg/max = 2/2/3 ms.
- write memory: [OK].

Delta Cisco pos-save de 20 segundos:
- Te0/3/0 input: 5.374 Gbps
- Te0/3/0 output: 5.727 Gbps
- Te0/1/0 input: 5.478 Gbps
- Te0/1/0 output: 5.080 Gbps

Datacom final (show interface utilization | nomore):
- ten-gigabit-ethernet-1/1/1: L2 RX 5.5G, L2 TX 5.3G
- ten-gigabit-ethernet-1/1/3: L2 RX 5.4G, L2 TX 5.6G

Datacom nao foi alterado por mim nesta etapa; foi usado apenas para leitura. A configuracao informada/observada no Datacom permanece LAG 1 LACP active com load-balance src-dst-ip e hash-function xor16.

Rollback Cisco se necessario:
configure terminal
 port-channel load-balance-hash-algo src-dst-ip
end
write memory
