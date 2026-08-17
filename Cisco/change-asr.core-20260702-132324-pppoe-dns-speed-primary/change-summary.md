# Mudanca DNS PPPoE - Speed como primario

Data: 2026-07-02

Objetivo:

Entregar o DNS recursivo da Speed como DNS primario para clientes PPPoE.

DNS definidos:

- IPv4 primario: `191.227.132.13`
- IPv4 secundario via PPP IPCP: `8.8.8.8`
- IPv6 primario: `2804:979C:2000:471::2`
- IPv6 secundarios via RA: `2001:4860:4860::8888` e `2606:4700:4700::1111`

Observacao tecnica:

Nos templates PPPoE, o comando `ppp ipcp dns` entrega dois DNS IPv4. Por isso ficou `191.227.132.13` como primario e `8.8.8.8` como secundario. Cloudflare ficou como secundario no IPv6 via RA. Se a preferencia for Cloudflare no IPv4 em vez de Google, trocar o segundo IP para `1.1.1.1`.

Templates alterados:

- `Virtual-Template1`
- `Virtual-Template77`
- `Virtual-Template78`

Configuracao final relevante:

```text
interface Virtual-Template1
 ipv6 nd ra dns server 2804:979C:2000:471::2 86400
 ipv6 nd ra dns server 2001:4860:4860::8888 86400
 ipv6 nd ra dns server 2606:4700:4700::1111 86400
 ppp ipcp dns 191.227.132.13 8.8.8.8

interface Virtual-Template77
 ipv6 nd ra dns server 2804:979C:2000:471::2 400
 ipv6 nd ra dns server 2001:4860:4860::8888 400
 ipv6 nd ra dns server 2606:4700:4700::1111 400
 ppp ipcp dns 191.227.132.13 8.8.8.8

interface Virtual-Template78
 ppp ipcp dns 191.227.132.13 8.8.8.8
```

Validacao:

- `191.227.132.13` possui ARP ativo na VLAN 471.
- `nslookup google.com 191.227.132.13` respondeu com IPv4 e IPv6.
- TCP/53 para `191.227.132.13` respondeu.
- Rota IPv6 para `2804:979C:2000:471::2` existe via `Port-channel3.471`.
- TCP/53 para `2804:979C:2000:471::2` ainda nao respondeu a partir desta maquina; o host DNS precisa estar configurado/ouvindo nesse IPv6.
- Configuracao salva com `write memory`.

Impacto:

- Novas sessoes PPPoE passam a receber os novos DNS.
- Sessoes ja conectadas podem precisar reconectar para renovar DNS via IPCP/RA.

Rollback:

Ver `rollback.txt`.

