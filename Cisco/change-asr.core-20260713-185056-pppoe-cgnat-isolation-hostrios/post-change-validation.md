# Pos-change - isolamento CGNAT PPPoE

Data: 2026-07-13

## Mudanca aplicada

Foi criada e aplicada a ACL `ACL_PPPOE_CGNAT_ISOLATION` no Cisco ASR para bloquear clientes CGNAT com origem `100.64.0.0/10` acessando:

- clientes `100.64.0.0/10`;
- redes internas privadas `10.0.0.0/8`;
- redes internas privadas `172.16.0.0/12`;
- redes internas privadas `192.168.0.0/16`.

O trafego restante segue permitido por `permit ip any any`, preservando acesso normal a Internet.

## Interfaces alteradas

```text
interface Virtual-Template1
 ip access-group ACL_PPPOE_CGNAT_ISOLATION in
interface Virtual-Template77
 ip access-group ACL_PPPOE_CGNAT_ISOLATION in
interface Virtual-Template78
 ip access-group ACL_PPPOE_CGNAT_ISOLATION in
```

## Validacao executada

Comandos executados:

```text
show running-config interface Virtual-Template1 | include access-group|peer default ip address pool
show running-config interface Virtual-Template77 | include access-group|peer default ip address pool
show running-config interface Virtual-Template78 | include access-group|peer default ip address pool
show ip access-lists ACL_PPPOE_CGNAT_ISOLATION
show ip interface Virtual-Template1 | include access list|Inbound|Outgoing
show ip interface Virtual-Template77 | include access list|Inbound|Outgoing
show ip interface Virtual-Template78 | include access list|Inbound|Outgoing
show ip interface Virtual-Access2.2176 | include access list|Inbound|Outgoing
write memory
show startup-config | section ip access-list extended ACL_PPPOE_CGNAT_ISOLATION
show startup-config | section interface Virtual-Template1
show startup-config | section interface Virtual-Template77
show startup-config | section interface Virtual-Template78
```

Resultados observados:

- ACL aplicada nos tres templates PPPoE.
- Interface ativa `Virtual-Access2.2176` herdou `Inbound access list is ACL_PPPOE_CGNAT_ISOLATION`.
- ACL ja apresentou matches nas quatro regras de bloqueio.
- Regra `permit ip any any` tambem apresentou matches, indicando que trafego normal continua passando.
- Configuracao salva com `write memory`.
- Startup-config confirmou a ACL e o `ip access-group` nos tres templates.

## Contadores observados

```text
deny 100.64.0.0/10 -> 100.64.0.0/10: matches observados
deny 100.64.0.0/10 -> 10.0.0.0/8: matches observados
deny 100.64.0.0/10 -> 172.16.0.0/12: matches observados
deny 100.64.0.0/10 -> 192.168.0.0/16: matches observados
permit ip any any: matches observados
```

## Rollback

Usar `rollback.txt` neste diretorio.
