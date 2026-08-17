# Auditoria - Graficos de consumo por porta Datacom

Data: 2026-08-12  
Escopo: dashboard Grafana `SW-DATACOM - Monitoramento Premium`  
Modo inicial: auditoria read-only de itens e series existentes

## Resultado

- Dashboard atualizada da versao 27 para a versao 28.
- Foram adicionados 13 graficos individuais, um para cada porta com par RX/TX real e saudavel no Zabbix.
- Cada painel apresenta RX e TX, valor atual e maximo do periodo selecionado.
- Os nomes operacionais das portas foram mantidos em formato legivel para o NOC.
- Os paineis foram organizados em duas colunas, sem sobreposicao com os paineis preexistentes.

## Portas publicadas

| Porta | Identificacao operacional |
|---|---|
| 1/1/1 | LACP Cisco |
| 1/1/2 | LACP Cisco |
| 1/1/3 | LACP Cisco |
| 1/1/4 | OLT Huawei |
| 1/1/5 | OLT FiberHome |
| 1/1/6 | OLT VSOL Malhador |
| 1/1/7 | OLT Alianca / Sr. AB |
| 1/1/8 | OLT VSOL Tamandua |
| 1/1/9 | OLT VSOL Trapia / Passaginha |
| 1/1/10 | Servidor Proxmox HP |
| 1/1/11 | Servidor Proxmox Intel |
| 1/1/12 | Switch TP-Link |
| 1/1/13 | MikroTik 750 VPN |

## Limites encontrados

- As portas 14 a 24 nao foram adicionadas porque nao havia pares atuais de itens de trafego RX/TX no host monitorado.
- A porta 23 ainda possui itens opticos, mas nao possui itens de trafego utilizaveis para o painel solicitado.
- A porta 7 apresentou valor atual igual a zero durante a validacao, com historico real presente. O zero foi preservado e nao substituido por dado artificial.
- O arquivo `Zabbix-Templates-main.zip` foi apenas inspecionado. Nenhum template foi importado ou aplicado.

## Validacoes executadas

- API Grafana/Zabbix: 26 de 26 series RX/TX retornaram frames sem erro.
- Estrutura da dashboard: 38 paineis totais e nenhuma colisao de grade.
- Validacao visual como operador: viewports 1600x1000 e 1280x800.
- Todos os titulos das portas 1 a 13 foram encontrados durante a navegacao visual.
- Textos, legendas, eixos e valores permaneceram legiveis nos dois viewports.

## Evidencias

- `docs/network/audits/evidence/2026-08-12-datacom-portas-v28-desktop.png`
- `docs/network/audits/evidence/2026-08-12-datacom-portas-v28-compact.png`

## Rollback

Backup integral da versao anterior e manifesto:

`.codex/backups/20260812-084829-datacom-portas-individuais-v27/`

Para rollback, restaurar o JSON da dashboard versao 27 pela API do Grafana com sobrescrita habilitada, conforme o `MANIFEST.md` do backup.
