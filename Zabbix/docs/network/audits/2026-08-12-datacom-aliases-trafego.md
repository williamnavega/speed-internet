# Auditoria - aliases de trafego Datacom

Data: 2026-08-12  
Dashboard: `SW-DATACOM - Monitoramento Premium`  
UID: `sw-datacom-core-speednet`

## Causa

Os paineis de consumo usam consultas dinamicas `top()`. Itens novos do LAG e da porta 2 passaram a entrar no resultado, mas nao possuiam aliases. Por isso o Grafana alternava entre nomes operacionais e nomes SNMP extensos.

Tambem existem duas series para a porta 2: uma identificada como `hundred-gigabit` e outra anterior como `ten-gigabit`.

## Alteracao

- Padronizados os aliases dos paineis `Consumo RX por porta (%)`, `Consumo TX por porta (%)` e `Trafego por porta - RX verde / TX amarelo`.
- Formato adotado: `P02 | LACP Cisco | RX`.
- LAG identificado como `LAG Cisco 30G`.
- Series antigas duplicadas recebem o sufixo `(legado)`.
- Consultas, itens, valores, cores e coleta nao foram alterados.

## Validacao

- Dashboard publicada na versao 31.
- Dashboard aberta como operador no periodo de 30 minutos.
- Os tres paineis exibiram dados atuais.
- Nenhum nome tecnico iniciado por `Interface` ou contendo sublinhados permaneceu nos tres paineis.
- Series atuais e legadas da porta 2 ficaram visualmente diferenciadas.

## Backup e rollback

Backup integral da versao 28:

`.codex/backups/20260812-095400-datacom-aliases-v28/`

O rollback consiste em restaurar o objeto `dashboard` do JSON pela API do Grafana com sobrescrita habilitada.

## Risco restante

A serie antiga da porta 2 continua coletando e foi preservada. A remocao ou desativacao desse item deve ser decidida em uma auditoria separada no Zabbix, depois de confirmar qual contador representa fisicamente a porta em producao.
