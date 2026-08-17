# Validacao pos-mudanca - OSPF VLAN 900

Data: 2026-07-07

Escopo: adjacencia OSPF entre Cisco ASR `Port-channel3.900` e MikroTik `vlan 900 - Gerencia VPN`.

## Causa raiz

O Cisco tinha `passive-interface default` no processo `router ospf 1` e a subinterface `Port-channel3.900` ainda estava passiva. A interface tinha `ip ospf 1 area 0`, mas nao enviava hellos OSPF.

Evidencia inicial:

- Cisco `show ip ospf interface Port-channel3.900`: `No Hellos (Passive interface)`.
- Cisco `show ip protocols`: `Port-channel3.900` listado em interfaces passivas.

## Alteracao aplicada

Aplicado no Cisco:

```text
configure terminal
 router ospf 1
  no passive-interface Port-channel3.900
end
write memory
```

Nenhuma configuracao foi alterada no MikroTik. O acesso ao MikroTik foi usado apenas para auditoria e validacao.

## Validacao Cisco

Comandos executados:

```text
show ip ospf neighbor detail
show ip ospf interface brief | include 900|Interface
show running-config | section router ospf 1
show startup-config | section router ospf 1
show ip route 191.224.132.9
ping 191.224.132.9 source Port-channel3.900 repeat 5 timeout 1
```

Resultados observados:

- Neighbor `191.224.132.9`, address `172.17.241.2`, interface `Port-channel3.900`, estado `FULL`.
- `Po3.900` em area `0`, tipo `P2P`, `Nbrs F/C 1/1`.
- Running-config e startup-config contem `no passive-interface Port-channel3.900`.
- Rota `191.224.132.9/32` aprendida via OSPF por `172.17.241.2` em `Port-channel3.900`.
- Ping para `191.224.132.9` com source `Port-channel3.900`: 5/5, 0% loss, RTT 1 ms.

## Validacao MikroTik

Comandos executados:

```text
/routing/ospf/neighbor/print detail
/routing/ospf/interface/print detail where interface="vlan 900 - Gerencia VPN"
/ping 172.17.241.1 count=5
```

Resultados observados:

- Neighbor Cisco `172.16.37.1`, address `172.17.241.1`, estado `Full`.
- Interface `vlan 900 - Gerencia VPN` com `172.17.241.2/30`, area `ospf-area-1`, network-type `ptp`, hello `10s`, dead `40s`.
- Ping para `172.17.241.1`: 5/5, 0% loss, RTT medio 576 us.

## Rollback

Se for necessario voltar ao estado anterior:

```text
configure terminal
 router ospf 1
  passive-interface Port-channel3.900
end
write memory
```

Impacto do rollback: a adjacencia OSPF da VLAN 900 deve cair novamente.
