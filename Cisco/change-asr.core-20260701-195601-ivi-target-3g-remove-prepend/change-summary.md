# Mudanca BGP - IVI alvo ~3G

Data: 2026-07-01

Objetivo:

Levar um pouco mais de trafego entrante para a IVI, com alvo operacional aceito de aproximadamente 2,43G a 3G.

Acao aplicada:

- Removido `set as-path prepend 275634` de `RM-IVI-OUT permit 10`.
- Removido `set as-path prepend 275634` de `RM-IVI-OUT-V6 permit 10`.
- Executado refresh BGP soft-out para IVI IPv4 e IPv6.
- Executado `write memory` apos validacao.

Nao alterado:

- Route-map de saida da UNIR.
- Prefix-lists.
- Prefixos anunciados.
- Sessoes BGP.

Resultado observado:

- IVI RX estabilizou em aproximadamente `2,43 Gbps` nas amostras coletadas.
- UNIR RX caiu de aproximadamente `8,59 Gbps` para aproximadamente `8,27 Gbps`.
- Usuario confirmou que `2,43` ja estava bom.

Arquivos de evidencia:

- `backup-running-config-pre-change.txt`
- `pre-change-audit.txt`
- `apply-change.txt`
- `post-change-immediate.txt`
- `post-change-traffic-samples.json`
- `post-change-traffic-samples-extended.json`
- `write-memory-and-final-check.txt`
- `rollback.txt`

Rollback:

Usar `rollback.txt` se precisar voltar a IVI para 1 prepend.
