# Pre-change - isolamento CGNAT PPPoE

Data: 2026-07-13

Escopo: bloquear clientes com origem `100.64.0.0/10` acessando outros clientes CGNAT e redes internas privadas da operacao no Cisco ASR.

## Estado auditado

Templates PPPoE relevantes:

- `Virtual-Template1`
- `Virtual-Template77`
- `Virtual-Template78`

Pool CGNAT observado:

```text
ip local pool cgn1 100.64.0.1 100.64.15.254
```

Estado antes:

- Templates PPPoE sem `ip access-group` inbound especifico para isolamento CGNAT.
- Existem clientes PPPoE ativos em `Virtual-Access2.x` com IPs `100.64.x.x`.

## Regra pretendida

Bloquear somente:

- origem `100.64.0.0/10` para destino `100.64.0.0/10`;
- origem `100.64.0.0/10` para destino `10.0.0.0/8`;
- origem `100.64.0.0/10` para destino `172.16.0.0/12`;
- origem `100.64.0.0/10` para destino `192.168.0.0/16`.

Manter Internet liberada com `permit ip any any`.

## Impacto esperado

- Cliente CGNAT nao acessa outro cliente CGNAT.
- Cliente CGNAT nao acessa redes internas privadas da operacao.
- Trafego normal para Internet continua permitido.
- Clientes fora da origem `100.64.0.0/10` nao sao bloqueados por esta ACL.
