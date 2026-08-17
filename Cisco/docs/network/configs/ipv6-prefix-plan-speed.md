# Plano IPv6 - Speed Internet

Status: proposta operacional documentada a partir da auditoria do Cisco ASR.

Data da auditoria: 2026-07-02

Equipamento base: `asr.core`

## Resumo executivo

O prefixo publico da Speed e `2804:979C::/32`, anunciado no BGP IPv6.

O `/126` aplicado no DNS da VLAN 471 nao e grande. Ele e pequeno e funciona para um enlace estatico com um gateway e um host. A melhoria de boas praticas e documentar que a VLAN 471 deve reservar o bloco logico `2804:979C:2000:471::/64`, usando por enquanto apenas o primeiro `/126`:

- VLAN reservada: `2804:979C:2000:471::/64`
- Em uso no Cisco: `2804:979C:2000:471::1/126`
- Host DNS sugerido: `2804:979C:2000:471::2/126`

Assim a rede fica organizada e ainda permite migrar essa VLAN para `/64` no futuro, caso precise SLAAC, VRRP, mais servidores ou NDP mais convencional.

## Estado atual encontrado

### Agregado e BGP

- Agregado Speed: `2804:979C::/32`
- Rota de descarte: `ipv6 route 2804:979C::/32 Null0`
- BGP anuncia: `network 2804:979C::/32`
- Prefix-list IVI: permite `2804:979C::/32`
- Prefix-list UNIR: permite `2804:979C::/32`

### Pools PPPoE / assinantes

- `WANSPEED`: `2804:979C::/46`, delegando `/61`
- `PDSPEED`: `2804:979C:1000::/40`, delegando `/56`
- `bloqueiov6pd`: `FEC0::/44`, delegando `/56`
- `bloqueiov6prefix`: `FEC1::/48`, delegando `/64`

Observacao: `FEC0::/44` e `FEC1::/48` sao faixas internas de bloqueio/estado especial, nao devem ser tratadas como prefixo publico navegavel.

### Infraestrutura ja em uso

- Loopback de gerencia: `2804:979C::1/128`
- Speedtest/infra: `2804:979C:2000::1/126`
- DNS VLAN 471: `2804:979C:2000:471::1/126`
- Proxmox/VMs VLAN 482: `2804:979C:2000:482::1/64`
- Transito IVI: `2804:9E0:C000:60::2/64`
- Transito UNIR: `2804:63FC::26/126`
- Outros prefixos `2804:63FC:*` pertencem ao contexto da UNIR/transito, nao ao plano interno do bloco `2804:979C::/32`.

## Plano recomendado por categoria

### 1. Agregado publico

Uso: anuncio BGP e rota Null0.

- `2804:979C::/32`

Regra:

- Anunciar apenas agregados/prefixos autorizados.
- Manter Null0 do agregado para evitar loops.
- Nao usar enderecos soltos sem registro em inventario.

### 2. PPPoE residencial

Uso atual:

- WAN/IA_NA: `2804:979C::/46`, delegando `/61`
- Prefix Delegation: `2804:979C:1000::/40`, delegando `/56`

Regra:

- Manter os pools atuais enquanto estiverem funcionando.
- Nao misturar infraestrutura estatica dentro desses pools.
- Qualquer novo pool deve ter nome claro, tamanho de delegacao definido e documentacao do Radius/BRAS.

### 3. Infraestrutura publica e servicos

Bloco recomendado:

- `2804:979C:2000::/48`

Uso:

- DNS.
- Zabbix/Grafana/NOC.
- Speedtest.
- Servidores publicos.
- Gateways de VLANs internas com servico publico.

Regra:

- Reservar um `/64` por VLAN ou servico.
- Se for um unico host estatico sem SLAAC/VRRP, pode configurar somente um `/126` dentro do `/64` reservado.
- Se houver mais de um host, SLAAC, VRRP, HA, containers, virtualizacao, balanceador ou crescimento previsivel, configurar `/64`.

Exemplos:

- VLAN 471 DNS:
  - Reservado: `2804:979C:2000:471::/64`
  - Em uso: `2804:979C:2000:471::/126`
  - Cisco: `2804:979C:2000:471::1`
  - Servidor: `2804:979C:2000:471::2`
- Speedtest:
  - Reservado: `2804:979C:2000::/64`
  - Em uso atual: `2804:979C:2000::1/126`
- VLAN 482 Proxmox/VMs:
  - Reservado: `2804:979C:2000:482::/64`
  - Cisco: `2804:979C:2000:482::1/64`
  - Hosts/VMs: `2804:979C:2000:482::2` em diante

### 4. Loopbacks e gerencia de roteadores

Bloco recomendado para padronizar daqui para frente:

- `2804:979C:ffff::/64`

Regra:

- Usar `/128` por equipamento.
- Loopback principal do ASR ja usa `2804:979C::1/128`; manter por compatibilidade.
- Novos equipamentos podem seguir `2804:979C:ffff::ID/128`, se aprovado.

### 5. Ponto-a-ponto roteador-roteador

Regra:

- Reservar um `/64` por enlace no inventario.
- Configurar `/127` quando o enlace for estritamente roteador-roteador.
- Usar `/126` somente quando houver motivo operacional especifico ou compatibilidade legada.

Motivo:

- RFC 6164 recomenda `/127` para links ponto-a-ponto entre roteadores.
- `/64` continua sendo a unidade natural de reserva/organizacao por link.

### 6. Corporativo / clientes empresariais

Bloco recomendado a definir formalmente antes de ativar:

- `2804:979C:3000::/40` ou outro bloco dedicado fora dos pools PPPoE.

Regra:

- Cliente corporativo pequeno: entregar `/56`.
- Cliente corporativo medio/grande: entregar `/48` quando houver roteamento, varias VLANs, filiais ou necessidade real.
- Nunca entregar prefixo corporativo de dentro dos pools residenciais sem registro.

### 7. Datacenter / virtualizacao / servidores internos

Bloco recomendado a definir formalmente antes de ativar:

- `2804:979C:4000::/48`

Regra:

- Reservar `/64` por VLAN de servidores.
- Usar `/126` apenas para enlace gateway-host isolado.
- Para Proxmox, cluster, VRRP, containers, VMs e redes de bridge, preferir `/64`.

## Decisao sobre a VLAN 471 DNS

Manter como esta por enquanto:

```text
interface Port-channel3.471
 description DNS Recursivo - Speed
 encapsulation dot1Q 471
 ip address 191.227.132.12 255.255.255.254
 ipv6 address 2804:979C:2000:471::1/126
```

Configuracao sugerida no servidor DNS:

```text
IPv6: 2804:979C:2000:471::2/126
Gateway: 2804:979C:2000:471::1
```

## DNS recursivo entregue aos clientes PPPoE

Status atual desde 2026-07-02:

- DNS IPv4 primario: `191.227.132.13`
- DNS IPv4 secundario via PPP IPCP: `8.8.8.8`
- DNS IPv6 primario: `2804:979C:2000:471::2`
- DNS IPv6 secundarios via RA:
  - `2001:4860:4860::8888`
  - `2606:4700:4700::1111`

Templates PPPoE ajustados:

- `Virtual-Template1`
- `Virtual-Template77`
- `Virtual-Template78`

Observacao:

O Cisco PPP IPCP entrega dois DNS IPv4 no template. Por isso o IPv4 ficou com Speed como primario e Google como secundario. Cloudflare ficou mantido como secundario no IPv6 via RA. Se for necessario priorizar Cloudflare no IPv4, trocar o secundario IPv4 de `8.8.8.8` para `1.1.1.1`.

Se a VLAN 471 passar a ter mais hosts ou HA:

```text
Cisco: 2804:979C:2000:471::1/64
Servidor DNS 1: 2804:979C:2000:471::53/64
Servidor DNS 2: 2804:979C:2000:471::54/64
Gateway: 2804:979C:2000:471::1
```

## Checklist antes de criar novo IPv6

1. Identificar categoria: PPPoE, infra, corporativo, datacenter, loopback ou transito.
2. Confirmar que o prefixo nao esta dentro de pool ativo, salvo quando for realmente assinante.
3. Reservar `/64` no inventario para a VLAN/servico.
4. Definir prefixo configurado:
   - `/128` para loopback.
   - `/127` para roteador-roteador.
   - `/126` para gateway-host estatico isolado.
   - `/64` para LAN, servidor com crescimento, SLAAC, VRRP, HA, virtualizacao ou multiplos hosts.
5. Validar no Cisco:
   - `show running-config | include <prefixo>`
   - `show ipv6 route <prefixo>`
   - `show ipv6 interface brief`
6. Fazer backup antes da mudanca.
7. Aplicar.
8. Validar rota conectada e vizinho NDP quando o host estiver configurado.
9. Salvar com `write memory`.
10. Atualizar este plano e o inventario.

## Referencias tecnicas

- RFC 6164: `/127` em links ponto-a-ponto entre roteadores.
- RFC 7421: analise da fronteira `/64` em IPv6.
- RIPE NCC IPv6 Addressing Plan: recomenda reservar `/64` por link/servico e, em muitos cenarios, configurar `/127` em ponto-a-ponto.
