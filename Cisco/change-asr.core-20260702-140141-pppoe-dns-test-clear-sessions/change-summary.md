# Teste PPPoE - renovacao de DNS por reconexao

Data: 2026-07-02

Objetivo:

Derrubar poucas sessoes PPPoE para validar que os clientes reconectam apos a mudanca de DNS nos templates.

DNS nos templates no momento do teste:

- IPv4: `191.227.132.13 8.8.8.8`
- IPv6: `2804:979C:2000:471::2`, `2001:4860:4860::8888`, `2606:4700:4700::1111`

Sessoes testadas:

1. MAC `900a.622e.b1b1`
   - Antes: Uniq `2880`, PPPoE SID `33103`, `Vi2.2714`, `PTA`
   - Depois: Uniq `2133`, PPPoE SID `58039`, `Vi2.2714`, `PTA`

2. MAC `74da.8816.cecb`
   - Antes: Uniq `1109`, PPPoE SID `40958`, `Vi2.2344`, `PTA`
   - Depois: Uniq `3495`, PPPoE SID `58094`, `Vi2.1453`, `PTA`

3. MAC `386b.1c10.8f89`
   - Antes: Uniq `379`, PPPoE SID `51563`, `Vi2.1171`, `PTA`
   - Depois: Uniq `2114`, PPPoE SID `58102`, `Vi2.3522`, `PTA`

Comandos usados:

```text
clear pppoe rmac 900a.622e.b1b1
clear pppoe rmac 74da.8816.cecb
clear pppoe rmac 386b.1c10.8f89
```

Resultado:

- As 3 sessoes voltaram em estado `PTA`.
- Nao foi executado clear em massa.
- Nao houve alteracao adicional na configuracao.

Evidencias:

- `pre-clear-audit.txt`
- `clear-rmac-parser.txt`
- `clear-two-more-sessions.txt`
- `post-clear-monitor-900a.txt`

