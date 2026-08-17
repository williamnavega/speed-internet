# Pos-change - OSPF rotas locais Cisco para MikroTik

Data: 2026-07-07

## Mudanca aplicada no Cisco

Foi criada uma prefix-list explicita com prefixos conectados locais do Cisco e uma route-map para redistribuir apenas esses conectados no OSPF:

```text
ip prefix-list PL-HOSTRIOS-OSPF-LOCAL-TO-CRS ...
route-map RM-HOSTRIOS-OSPF-CONNECTED-TO-CRS permit 10
 match ip address prefix-list PL-HOSTRIOS-OSPF-LOCAL-TO-CRS
 set metric 10
 set metric-type type-1
router ospf 1
 redistribute connected subnets route-map RM-HOSTRIOS-OSPF-CONNECTED-TO-CRS
```

A configuracao foi salva com `write memory`.

## Resultado no Cisco

Comandos executados:

```text
show startup-config | section router ospf 1
show startup-config | include PL-HOSTRIOS-OSPF-LOCAL-TO-CRS|RM-HOSTRIOS-OSPF-CONNECTED-TO-CRS|redistribute connected
show ip ospf neighbor detail
show ip ospf database external self-originate
```

Resultados observados:

- Startup-config contem `redistribute connected subnets route-map RM-HOSTRIOS-OSPF-CONNECTED-TO-CRS`.
- Prefix-list `PL-HOSTRIOS-OSPF-LOCAL-TO-CRS` persistida na startup-config.
- Neighbor MikroTik `191.224.132.9`, address `172.17.241.2`, segue em `FULL` via `Port-channel3.900`.
- Cisco passou a originar Type-5 AS External LSAs, metric-type `E1`, metric `10`, advertising router `172.16.37.1`.

## Resultado no MikroTik

Comandos executados:

```text
/routing/ospf/neighbor/print detail
/ip/route/print count-only where ospf
/ip/route/print terse where dst-address="172.16.37.1/32"
/ip/route/print terse where dst-address="191.227.132.12/31"
/ping 172.16.37.1 count=5
/ping 191.227.132.12 count=5
```

Resultados observados:

- Neighbor Cisco `172.16.37.1`, address `172.17.241.1`, estado `Full`.
- MikroTik instalou `66` rotas OSPF.
- Rota `172.16.37.1/32`: `DAo`, gateway `172.17.241.1%vlan 900 - Gerencia VPN`.
- Rota `191.227.132.12/31`: `DAo`, gateway `172.17.241.1%vlan 900 - Gerencia VPN`.
- Ping para `172.16.37.1`: 5/5, 0% loss, RTT medio 670 us.
- Ping para `191.227.132.12`: 5/5, 0% loss, RTT medio 642 us.

## Observacao de seguranca

Durante login no MikroTik, apareceram mensagens de falha de login via Telnet vindas de IPs externos. Isso nao foi alterado nesta janela, mas merece auditoria separada de servico Telnet/firewall input.

## Rollback

Usar o arquivo `rollback.txt` deste diretorio.
