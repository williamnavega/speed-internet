# OSPF VLAN 900 - Cisco ASR x MikroTik CRS

Data: 2026-07-07

Equipamentos:

- Cisco ASR: `Port-channel3.900`, IPv4 `172.17.241.1/30`, OSPF process `1`, area `0`.
- MikroTik RouterOS: `vlan 900 - Gerencia VPN`, IPv4 `172.17.241.2/30`, OSPF area `ospf-area-1`.

## Problema

A adjacencia OSPF da VLAN 900 nao fechava entre Cisco e MikroTik.

## Diagnostico

O Cisco estava com o processo OSPF usando `passive-interface default`. A interface `Port-channel3.900` estava habilitada no OSPF pela configuracao da interface, mas continuava passiva no processo OSPF.

Sintoma principal no Cisco:

```text
No Hellos (Passive interface)
```

No MikroTik, a interface OSPF estava ativa como `ptp`, com hello/dead compativeis com o Cisco. Captura OSPF no MikroTik confirmou pacotes OSPF bidirecionais na VLAN 900.

## Correcao

Foi liberada a interface VLAN 900 dentro do processo OSPF do Cisco:

```text
router ospf 1
 no passive-interface Port-channel3.900
```

A configuracao foi salva no Cisco apos a vizinhanca chegar a `FULL`.

## Validacao

Cisco:

- Neighbor `191.224.132.9` em `FULL` via `Port-channel3.900`.
- `Po3.900` com `Nbrs F/C 1/1`.
- Rota OSPF `191.224.132.9/32` via `172.17.241.2`.
- Ping Cisco para `191.224.132.9` com source `Port-channel3.900`: 5/5.
- Running-config e startup-config conferidos com `no passive-interface Port-channel3.900`.

MikroTik:

- Neighbor Cisco `172.16.37.1` em `Full`.
- Interface `vlan 900 - Gerencia VPN` em OSPF `ptp`.
- Ping MikroTik para `172.17.241.1`: 5/5, 0% loss.

## Evidencias

Diretorio da mudanca:

`Cisco/change-asr.core-20260707-150939-ospf-po3-900-hostrios/`

Arquivos:

- `pre-change-cisco-ospf-audit.txt`
- `apply-no-passive-output.txt`
- `post-change-validation.md`
- `rollback.txt`
