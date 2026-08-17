# Playbook - Alocacao IPv6 em ISP

Use este playbook antes de criar IPv6 novo no Cisco ASR da Speed.

## Regra curta

- `/128`: loopback.
- `/127`: ponto-a-ponto roteador-roteador.
- `/126`: gateway-host estatico isolado, sem SLAAC/VRRP e sem crescimento previsto.
- `/64`: VLAN, LAN, servidor com mais de um host, virtualizacao, HA, VRRP, SLAAC ou rede que pode crescer.
- `/56`: cliente corporativo padrao ou assinante com Prefix Delegation.
- `/48`: POP, datacenter, cliente grande ou bloco organizacional.

## Fluxo

1. Classificar o uso:
   - Infraestrutura.
   - PPPoE residencial.
   - Corporativo.
   - Datacenter/servidores.
   - Transito.
   - Loopback.
2. Conferir o plano em `docs/network/configs/ipv6-prefix-plan-speed.md`.
3. Consultar o Cisco em modo read-only:

```text
show running-config | include <prefixo>
show ipv6 route <prefixo>
show ipv6 interface brief
show running-config interface <interface>
```

4. Fazer backup:

```text
terminal length 0
show running-config
show running-config interface <interface>
show ipv6 route <prefixo>
```

5. Criar rollback antes da mudanca.
6. Aplicar a configuracao.
7. Validar:

```text
show running-config interface <interface>
show ipv6 interface <interface>
show ipv6 route <prefixo>
show ipv6 neighbors interface <interface>
```

8. Salvar:

```text
write memory
```

9. Atualizar documentacao e inventario.

## Padrao Speed para infra

Tratar `2804:979C:2000::/48` como bloco de infraestrutura publica/servicos, salvo decisao futura diferente.

Reservar um `/64` por VLAN/servico, mesmo quando a configuracao ativa usar `/126`.

Exemplo DNS VLAN 471:

```text
Reservado: 2804:979C:2000:471::/64
Configurado no Cisco: 2804:979C:2000:471::1/126
Host DNS: 2804:979C:2000:471::2/126
```

## Quando trocar /126 para /64

Trocar para `/64` quando aparecer qualquer uma destas condicoes:

- Mais de um host na VLAN.
- VRRP/HSRP/alta disponibilidade.
- SLAAC.
- Bridge/Proxmox/containers.
- Balanceador.
- Rede de servidores com crescimento.
- Necessidade de troubleshooting mais simples com padrao IPv6 comum.

## Cuidados

- Nao usar prefixos de PPPoE em infraestrutura estatica.
- Nao usar prefixo de infra para cliente residencial.
- Nao criar prefixo novo sem registrar categoria, VLAN, gateway, host e rollback.
- Nao anunciar prefixo mais especifico no BGP sem necessidade tecnica e autorizacao.

