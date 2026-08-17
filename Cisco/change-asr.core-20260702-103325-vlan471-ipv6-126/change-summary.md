# Mudanca IPv6 - VLAN 471 DNS Recursivo

Data: 2026-07-02

Interface:

- `Port-channel3.471`
- Descricao: `DNS Recursivo - Speed`
- VLAN: `471`

IPv4 mantido:

- Cisco/gateway: `191.227.132.12/31`
- Host esperado do outro lado: `191.227.132.13`

IPv6 adicionado:

- Bloco: `2804:979C:2000:471::/126`
- Cisco/gateway: `2804:979C:2000:471::1/126`
- Host livre para o outro lado: `2804:979C:2000:471::2/126`

Comando aplicado:

```text
configure terminal
interface Port-channel3.471
 ipv6 address 2804:979C:2000:471::1/126
end
write memory
```

Validacao:

- Interface `Port-channel3.471` permaneceu `up/up`.
- IPv6 saiu de estado tentative.
- Rota conectada criada:
  - `C 2804:979C:2000:471::/126 via Port-channel3.471`
- Configuracao salva com `write memory`.

Observacao:

- No momento da validacao, nao havia vizinho IPv6 aprendido na VLAN 471. O host do outro lado ainda precisa receber/configurar o IPv6 `2804:979C:2000:471::2/126` com gateway `2804:979C:2000:471::1`.

Arquivos de evidencia:

- `pre-change-ipv6-audit.txt`
- `backup-running-config-pre-change.txt`
- `apply-change.txt`
- `post-dad-validation.txt`
- `write-memory-and-final-check.txt`
- `rollback.txt`

