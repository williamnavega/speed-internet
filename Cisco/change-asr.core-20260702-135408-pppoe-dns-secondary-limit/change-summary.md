# Auditoria - limite de DNS PPPoE no Cisco

Data: 2026-07-02

Pedido:

Entregar DNS recursivo da Speed como primario e dois DNS secundarios IPv4 e IPv6 para os clientes.

Resultado tecnico:

- IPv6: suportado e ja configurado com 1 primario + 2 secundarios.
- IPv4 via `ppp ipcp dns`: o Cisco IOS deste ASR aceita apenas 1 primario + 1 secundario.

Parser consultado:

```text
ppp ipcp dns 191.227.132.13 ?
  A.B.C.D  Secondary DNS IP address
  aaa      Use DNS data from AAA
  accept   Accept any non zero DNS address
  <cr>     <cr>

ppp ipcp dns 191.227.132.13 8.8.8.8 ?
  aaa     Use DNS data from AAA
  accept  Accept any non zero DNS address
  <cr>    <cr>
```

Configuracao atual validada:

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

Conclusao:

Para IPv4, entregar Speed + Google + Cloudflare diretamente pelo `ppp ipcp dns` nao e suportado neste template. As opcoes sao:

1. Manter `191.227.132.13` + `8.8.8.8`.
2. Trocar o secundario para Cloudflare: `191.227.132.13` + `1.1.1.1`.
3. Usar AAA/RADIUS para tentar politica especifica de DNS, se o SGP/Radius suportar e for validado em cliente real.

Aplicacao em clientes ativos:

- Novas sessoes PPPoE ja recebem a configuracao atual.
- Sessoes ativas so renovam DNS ao reconectar/renegociar.
- Nao foi executado `clear pppoe session` em massa porque derruba clientes conectados.

