# Auditoria - Graficos Cisco no modelo amplo

Data: 2026-08-12  
Dashboard: `SPEED NOC - Visao Geral Cisco`  
UID: `speed-noc-visao-geral`

## Resultado

- Dashboard atualizada da versao 76 para a versao 78.
- Os cinco graficos das portas fisicas Cisco passaram a ocupar a largura total.
- Os paineis foram empilhados verticalmente, seguindo o modelo visual dos graficos de operadoras.
- Curvas RX/TX suaves e continuas, linha de 3 px e preenchimento com opacidade moderada.
- RX permanece verde e TX amarelo.
- Legenda inferior apresenta valor atual e maximo do periodo.

## Interfaces

- `Te0/1/0` - Datacom LACP membro 2
- `Te0/2/0` - Datacom LACP membro 3
- `Te0/3/0` - Datacom LACP membro 1
- `Gi0` - interface fisica atualmente zerada
- `Gi0/0/1` - interface fisica atualmente zerada

## Validacoes

- Versao final: 78.
- 41 paineis totais, preservando os demais blocos do NOC.
- 10 de 10 consultas RX/TX retornaram series com pontos e sem erro.
- Cinco de cinco paineis em largura total, com curva suave e continuidade visual.
- Validacao como operador em 1600x1000 e 1280x800.
- Titulos, escalas e legendas permaneceram legiveis e sem sobreposicao.

## Evidencias

- `docs/network/audits/evidence/2026-08-12-cisco-portas-v78-modelo-amplo-desktop.png`
- `docs/network/audits/evidence/2026-08-12-cisco-portas-v78-modelo-amplo-compact.png`

## Rollback

Backup integral e manifesto:

`.codex/backups/20260812-091301-cisco-graficos-amplos-v76/`

Restaurar o objeto `dashboard` de `speed-noc-visao-geral-v76.json` pela API do Grafana com `overwrite=true`, conforme o `MANIFEST.md`.

Nenhuma configuracao do Cisco, SNMP ou Zabbix foi alterada.
