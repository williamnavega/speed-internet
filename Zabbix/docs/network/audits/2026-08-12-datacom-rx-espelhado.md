# Auditoria - RX espelhado nos graficos Datacom

Data: 2026-08-12  
Dashboard: `SW-DATACOM - Monitoramento Premium`  
UID: `sw-datacom-core-speednet`

## Causa

Os graficos individuais das portas 1 a 13 exibiam RX e TX no mesmo lado positivo do eixo. Isso dificultava distinguir entrada e saida quando as curvas ficavam proximas.

## Alteracao

- Aplicada a transformacao visual `negative-Y` somente ao RX verde nos paineis 26 a 38.
- TX amarelo permanece no eixo positivo.
- Legenda e tooltip continuam exibindo valores reais positivos.
- Itens, consultas, historico e coleta do Zabbix nao foram alterados.

## Validacao

- Dashboard publicada na versao 32.
- API confirmou `custom.transform=negative-Y` nos 13 overrides RX.
- Dashboard carregada como operador com janela de 30 minutos e dados atuais.
- Legendas das portas 1 e 2 confirmaram RX/TX com valores positivos reais.
- Revisao visual confirmou TX acima e RX abaixo do eixo zero.

## Backup e rollback

Backup integral da versao 31:

`.codex/backups/20260812-100300-datacom-rx-invertido-v31/`

Restaurar o objeto `dashboard` do JSON pela API do Grafana com `overwrite=true`.
