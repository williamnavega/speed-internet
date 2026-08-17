# Auditoria - Speed NOC Cisco CGNAT/BPA

Data/hora: 2026-07-31 01:31 America/Bahia

Escopo: melhoria do dashboard Grafana `SPEED NOC - Visao Geral Cisco`, UID `speed-noc-visao-geral`, para visao NOC profissional de operadoras, consumo, CGNAT/BPA, PPPoE, recursos Cisco, interfaces, BGP e optica.

## Referencias usadas

- Documentacao oficial Grafana: variaveis de dashboard.
- Documentacao oficial Grafana: opcoes padrao de paineis, unidades, decimais e display.
- Documentacao oficial Grafana: Dashboard HTTP API.

Decisao: manter o dashboard existente no Grafana e reorganizar seus paineis via API, usando apenas datasource Zabbix real. Nenhum template externo ou codigo de terceiros foi importado.

## Dashboard alterado

| Dashboard | UID | Versao antes | Versao depois | Paineis finais |
| --- | --- | ---: | ---: | ---: |
| SPEED NOC - Visao Geral Cisco | `speed-noc-visao-geral` | 50 | 61 | 33 |

## Backup

Backup criado antes da alteracao:

- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260731-012340-speed-noc-cgnat-bpa-dashboard\`
- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260731-013434-speed-noc-elegant-wallboard\`
- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260731-014636-speed-noc-operadoras-sem-vlan2000\`
- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260731-015556-speed-noc-graph-refine-v54\`
- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260731-020549-speed-noc-visual-polish-v55\`
- `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Zabbix\.codex\backups\20260731-021302-speed-noc-portas-criticas-table-fix-v61\`

Arquivos principais:

- `before-dashboard-api.json`
- `inventory-before-sanitized.json`
- `after-candidate-dashboard.json`
- `after-save-dashboard-api.json`
- `save-response-sanitized.json`
- `validation-final-sanitized.json`
- `browser-validation-sanitized.json`
- `MANIFEST.md`

## Alteracoes aplicadas

O dashboard foi reorganizado em secoes:

- `Resumo executivo`
- `Operadoras e consumo de link`
- `CGNAT, BPA e PPPoE`
- `Cisco recursos e saude`
- `Interfaces e portas`
- `BGP e optica`
- `Qualidade da coleta`

Segunda passada visual aplicada apos comparacao com exemplos de NOC/wallboard:

- Faixa superior estilo NOC: `SPEED NOC - OPERADORAS, CDN E CGNAT`.
- Tres donuts no primeiro viewport: `OPERADORAS RX`, `TRANSITO / CDN / IX` e `CORE RX/TX`.
- Linha compacta de KPIs: ICMP, SNMP, PPPoE, NAT, binds, CPU, memoria e uptime.
- Graficos grandes em grade 2 colunas para UNIR, GGC Google, IVI/transito e core total.
- Detalhes investigativos movidos para baixo: CGNAT/BPA, core Cisco, portas, BGP, optica e qualidade da coleta.
- Reducao de paineis de 43 para 31 para diminuir carga cognitiva.

Correcao posterior de classificacao:

- A VLAN 2000 foi removida dos paineis de operadoras/CDN/IX porque nao e operadora.
- O agrupamento de operadoras ficou restrito a `UNIR`, `GGC Serlink` e `IVI`.
- O painel `TRANSITO / CDN / IX` foi renomeado para `OPERADORAS E GGC`.
- O painel `GGC GOOGLE - VLAN431` foi renomeado para `GGC SERLINK - VLAN431`.
- Os labels de legenda passaram de `GGC Google RX/TX` para `GGC Serlink RX/TX`.
- A VLAN 2000 pode aparecer apenas em inventario geral de portas caso esteja sendo coletada automaticamente como interface, mas nao como operadora.

Refinamento posterior de leitura NOC:

- O donut duplicado de operadoras foi removido; a primeira linha ficou separada em `PARTICIPACAO RX`, `PARTICIPACAO TX` e `CORE RX/TX`.
- Os graficos de trafego foram renomeados para leitura direta: `ENTRADA (RX) - OPERADORAS`, `SAIDA (TX) - OPERADORAS`, `UNIR - RX x TX`, `GGC SERLINK - RX x TX`, `IVI - RX x TX` e `CORE TOTAL - RX x TX`.
- `PORTAS CRITICAS` deixou de usar stat cards com nomes pequenos e virou tabela `PORTAS CRITICAS - STATUS`, com colunas `Porta` e `Status`.
- `BGP ESTADO ATUAL` deixou de usar stat cards com nomes pequenos e virou tabela `BGP - PEERS`, com colunas `Peer / ASN` e `Estado`.
- Peers BGP IPv6 coletados em formato decimal por byte foram abreviados para IPv6 compacto com ASN quando possivel.

Metricas com serie real usadas:

- ICMP ping, perda e latencia.
- Disponibilidade SNMP.
- PPPoE online, PPPoE IPv4 e indicador IPv6 disponivel.
- NAT/CGN: traducoes com porta ativas.
- NAT/CGN: binds de enderecos ativos.
- Operadoras: UNIR VLAN806 RX/TX, IVI VLAN406 RX/TX e GGC Serlink VLAN431 RX/TX.
- Trafego backbone RX/TX total.
- CPU 1 min, CPU 5 min e memoria usada.
- Temperaturas Cisco.
- Status de interfaces e portas criticas.
- BGP e prefixos aceitos.
- Potencia optica e corrente bias dos transceivers.

## Validacao GGC

O painel de participacao por operadora usa o item:

- `Interface Po3.431(SERLINK-BGP-VLAN431): Bytes In`

Leitura conferida em modo read-only as 2026-07-31 01:30:52 America/Bahia:

- UNIR RX: aproximadamente 1.95 Gb/s.
- GGC Google RX: aproximadamente 119.96 Mb/s.
- IVI RX: 0 b/s.
- GGC Google TX: 0 b/s.

Conclusao: o consumo exibido para GGC esta correto como RX instantaneo da VLAN431 no Cisco. A porcentagem do grafico representa a participacao do GGC dentro do conjunto RX de operadoras monitoradas, nao a ocupacao total do cache Google nem RX+TX somados.

## BPA/CGNAT - lacunas reais

Itens solicitados que ainda nao apareceram como serie Zabbix no host `CISCO`:

- IPs publicos livres/usados reais por pool.
- Percentual de ocupacao do pool publico.
- Enderecos privados usados/livres em CGN1 e CGN2.
- Falhas de alocacao de blocos.
- Misses e drops do pool.
- PAP configurado.
- Tamanho e passo dos blocos BPA.
- QFP especifico.
- Tendencia de esgotamento baseada em capacidade real do pool.

Esses itens ficaram documentados no proprio dashboard como lacunas de coleta para evitar numero inventado. Para ativar contadores reais, sera necessario criar coleta Zabbix por SNMP/OID, script externo, trap ou auditoria de configuracao do Cisco.

## Validacoes

Validacao via Grafana/Zabbix API:

- Dashboard salvo na versao 61.
- 33 paineis finais.
- Paineis principais de operadoras validados via API com targets Zabbix reais.
- 0 paineis finais com zero serie.
- Painel `PORTAS CRITICAS - STATUS` validado via API com 6 portas retornando serie real.
- Painel `BGP - PEERS` validado via API com 6 peers retornando serie real.

Validacao visual autenticada via Chrome:

- Rota aberta: `http://191.227.132.5:3000/d/speed-noc-visao-geral/speed-noc-visao-geral-cisco`.
- Variavel router: `CISCO`.
- Variavel interface: `Po3.806(VLAN806 - Link operadora via agregacao Speed)`.
- Secoes novas visualizadas no dashboard.
- Evidencia visual salva em `speed-noc-v52-top.png`.
- Evidencia visual posterior salva em `speed-noc-v53-operadoras.png`.
- Evidencia visual de legibilidade salva em `speed-noc-v61-current.png`.
- Sem `No data` detectado no DOM observado.
- Sem erro de painel/datasource detectado no DOM observado.

Nao foram salvos segredos nos arquivos de backup, auditoria ou validacao.

## Rollback

Para reverter:

1. Abrir o backup `20260731-012340-speed-noc-cgnat-bpa-dashboard`.
2. Restaurar `before-dashboard-api.json` via Grafana API `/api/dashboards/db` com `overwrite=true` ou pela UI de JSON model/import.
3. Reabrir o dashboard `speed-noc-visao-geral` e confirmar retorno da versao anterior.

## Observacoes

- Nenhum host, template, trigger, item, SNMP, equipamento Cisco ou configuracao de rede foi alterado.
- A melhoria foi restrita ao dashboard Grafana.
- Os dados BPA ausentes nao foram simulados.

## Correcao da amostragem do topo - versao 64

Problema observado:

- Os donuts de participacao usavam `lastNotNull` sobre a amostra SNMP bruta.
- Amostras transitorias muito baixas ou em zero faziam UNIR/GGC aparecerem em
  poucos bits por segundo e distorciam os percentuais.
- Os aliases dependiam apenas de override visual e o nome completo da interface
  podia reaparecer na legenda.

Correcao aplicada:

- Paineis 301, 302 e 303 usam `groupBy(5m, avg)`.
- A participacao do donut usa a media do periodo selecionado.
- Aliases foram gravados diretamente nos targets: `UNIR RX/TX`,
  `GGC Serlink RX/TX`, `IVI RX/TX` e `Core RX/TX`.
- VLAN 2000 continua fora dos paineis de operadoras.

Validacao via Grafana/Zabbix API:

- Dashboard salvo na versao 64.
- UNIR RX: ultima media de 5 minutos validada em aproximadamente 2.57 Gb/s.
- GGC Serlink RX: ultima media de 5 minutos validada em aproximadamente
  164.24 Mb/s.
- Todas as series retornaram dados e aliases curtos.
- Evidencias sanitizadas em
  `.codex/backups/20260731-092100-speed-noc-top-stable-sampling-v62/`.

Validacao visual final:

- O dashboard autenticado foi recarregado no Chrome.
- A captura final nao concluiu por timeout da pagina.
- O endpoint de renderizacao confirmou que o plugin Grafana Image Renderer nao
  esta instalado.
- `VALIDACAO VISUAL NAO EXECUTADA` para a aparencia final da versao 64.
