# Pre-change - OSPF rotas locais Cisco para MikroTik

Data: 2026-07-07

Escopo: permitir que o MikroTik `172.17.241.2` receba rotas locais/conectadas selecionadas do Cisco via OSPF na VLAN 900.

## Estado antes da mudanca

OSPF no Cisco:

```text
router ospf 1
 router-id 172.16.37.1
 log-adjacency-changes detail
 passive-interface default
 no passive-interface Port-channel3.900
```

Neighbor:

```text
Neighbor 191.224.132.9, interface address 172.17.241.2
Interface Port-channel3.900
State FULL
```

LSA self-originated pelo Cisco antes:

- Router-LSA apenas com o enlace P2P para `191.224.132.9`.
- Stub network apenas `172.17.241.0/30`.
- Nenhum external LSA self-originated.
- Nenhum summary LSA self-originated.

Conclusao: OSPF estava fechado, mas o Cisco nao anunciava rotas locais para o MikroTik.

## Estrategia escolhida

Usar `redistribute connected subnets` com route-map e prefix-list explicitos.

Motivo:

- Evita redistribuir PPPoE, Virtual-Access, default route ou rotas dinamicas.
- Permite controlar exatamente quais prefixos locais do Cisco entram no OSPF para o CRS/MikroTik.
- Mantem a VLAN 900 como unico enlace ativo OSPF com hellos.

## Prefixos planejados

Somente prefixos conectados locais observados no Cisco, excluindo Virtual-Access/PPPoE dinamico.
