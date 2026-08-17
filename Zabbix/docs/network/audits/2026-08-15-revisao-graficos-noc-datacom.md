# Revisao dos graficos NOC e Datacom

Data: 2026-08-15  
Modo: read-only  
Ambiente: Grafana e Zabbix Speed Internet

## Dashboards auditados

- `SW-DATACOM - Monitoramento Premium`, UID `sw-datacom-core-speednet`, versao 37.
- `SPEED NOC - Visao Geral Cisco`, UID `speed-noc-visao-geral`, versao 78.

## Resultado geral

- Datacom: 33 paineis de dados consultados; todos retornaram frames e pontos na janela de 30 minutos.
- NOC Cisco: 32 paineis de dados consultados; todos retornaram frames e pontos na janela de 30 minutos.
- Os paineis de texto nao foram classificados como falha de coleta.
- Nao foram observados `No data`, erro de consulta, `NaN`, nome tecnico cru ou sobreposicao na area principal validada.
- ICMP: unidade `s` no item e escala automatica correta em `us`; valores entre aproximadamente 0,215 e 0,524 ms, sem perda no periodo de tres horas.
- RX/TX, CPU, memoria, PPPoE, NAT, temperaturas, BGP, status de portas e opticas retornaram dados.

## Achados

### Atencao - IVI sem trafego RX

- Interface monitorada: `Po3.406 (LINK-IVI)`.
- Estado operacional: UP durante toda a janela verificada.
- RX: 0 b/s em todos os pontos de 30 minutos.
- TX: aproximadamente 482 a 524 b/s.
- O grafico esta consultando o item correto e representa o dado recebido. Confirmar se o link esta em espera ou se deveria transportar clientes.

### Apresentacao - potencia optica

- O sensor RX do subslot 0/3 retornou entre 0,20 e 0,30 dBm.
- O Grafana abrevia automaticamente como `200 mdBm` a `300 mdBm`.
- O valor numerico e coerente com 0,20 a 0,30 dBm, mas a notacao `mdBm` e inadequada para leitura operacional. Recomenda-se exibir dBm sem prefixo automatico.

### Ambiente Grafana - plugin Loki Explore

- O navegador registrou falha ao carregar `grafana-lokiexplore-app` por dependencia `react/jsx-runtime` nao resolvida.
- Os paineis Zabbix auditados continuaram funcionando.
- Revisar compatibilidade ou remover/desabilitar o plugin se nao estiver em uso.

## Validacao visual

- Dashboard NOC aberta com perfil autenticado, router `CISCO` e janela de 30 minutos.
- Painel ICMP aberto isoladamente em janela de tres horas.
- Participacao de operadoras, PPPoE, NAT, CPU, memoria, inventario, BGP e opticas ficaram legiveis.
- Nenhuma configuracao foi publicada durante esta auditoria.
