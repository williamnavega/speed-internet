# Teste PPPoE - clear de 300 sessoes para renovar DNS

Data: 2026-07-02

Objetivo:

Derrubar aproximadamente 300 sessoes PPPoE para testar renovacao dos DNS entregues pelos templates.

DNS ativos nos templates:

- IPv4: `191.227.132.13 8.8.8.8`
- IPv6: `2804:979C:2000:471::2`, `2001:4860:4860::8888`, `2606:4700:4700::1111`

Metodo:

- Coletada lista completa com `show pppoe session`.
- Selecionadas 300 sessoes em estado `PTA`, por MAC remoto.
- Executado `clear pppoe rmac <mac>` individualmente para cada MAC.
- Nao foi usado `clear pppoe all`.

Estado antes:

- `4116` sessoes em `PTA`.
- `4118` sessoes totais.

Monitoramento:

- 14:08:51: `277/300` MACs selecionados ja tinham voltado.
- 14:09:22: `297/300` MACs selecionados ja tinham voltado.
- 14:09:54: `298/300` MACs selecionados ja tinham voltado.
- 14:10:56: `298/300` MACs selecionados continuavam de volta.
- 14:12:39: total geral voltou para `4118` sessoes em `PTA`.

MACs da amostra que nao reapareceram na janela de monitoramento:

- `6083.e76b.4753`, antes em `Po3.141`, `Vi2.1035`.
- `d844.890f.a3db`, antes em `Po3.2000`, `Vi2.1064`.

Conclusao:

- O teste de reconexao em massa parcial foi bem sucedido para `298/300` MACs selecionados.
- O total geral da borda voltou para `4118` sessoes em `PTA`.
- Novas/reconectadas herdam os DNS configurados nos templates.

Evidencias:

- `pre-clear-full-session-list.txt`
- `selected-300-sessions.csv`
- `clear-300-commands.txt`
- `clear-300-execution-output.txt`
- `post-clear-monitor-summary.csv`
- `final-spot-check-after-extra-minute.txt`

