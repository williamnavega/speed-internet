# Documentacao de rede - Cisco/Speed

## Playbooks

- [Issabel e GOIP Speed](playbooks/issabel-goip-speed.md)
  - Quando usar: troubleshooting de chamadas/SIP/SMS envolvendo Issabel `191.227.132.17`, GOIP `172.31.251.2` e Cisco `asr.core`.
  - Observacao: credenciais nao devem ser gravadas neste repositorio. Usar apenas as credenciais fornecidas pelo usuario no momento da manutencao.

## Inventarios e configs

- [Plano IPv6 Speed](configs/ipv6-prefix-plan-speed.md)
  - Quando usar: antes de criar IPv6 em VLAN, PPPoE, infraestrutura, DNS, Zabbix, Grafana, datacenter, corporativo, loopback ou transito.
  - Observacao: define o uso recomendado de `/64`, `/127`, `/126`, `/128`, `/56` e blocos por categoria.
- [Inventario de IPs e equipamentos Speed](configs/speed-inventory.md)
  - Fonte: planilha `ALOCACAO DE IP.xlsx` enviada pelo usuario.
  - Quando usar: localizar equipamentos, IPs publicos/privados, OLTs, switches, Cisco, Issabel, GOIP, SGP, DNS, Proxmox e redes de gerencia.
  - Observacao: arquivo sanitizado; senhas e logins da planilha foram removidos.
- [Extrato JSON sanitizado](configs/speed-inventory-extract.json)
  - Quando usar: busca automatica por IP/equipamento durante troubleshooting.
  - Observacao: nao contem senha em claro.

## Playbooks IPv6

- [Alocacao IPv6 em ISP](playbooks/ipv6-prefix-allocation.md)
  - Quando usar: antes de aplicar qualquer prefixo IPv6 novo no Cisco.
  - Observacao: exige backup, rollback, validacao de rota/interface e atualizacao do inventario.

## Auditorias e correcoes recentes

- [OSPF VLAN 900 - Cisco ASR x MikroTik CRS](audits/ospf-vlan900-mikrotik-cisco-20260707.md)
  - Quando usar: troubleshooting da adjacencia OSPF entre `Port-channel3.900` no Cisco e `vlan 900 - Gerencia VPN` no MikroTik.
  - Observacao: causa raiz confirmada foi interface OSPF passiva no processo `router ospf 1` do Cisco.
