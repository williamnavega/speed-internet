# Auditoria - Recuperacao dos graficos em janela de 30 minutos

Data: 2026-08-12  
Servidor: Zabbix Speed  
Escopo: `zabbix-server`, pollers SNMP e dashboard Cisco

## Sintoma

- Em janelas de 30 minutos, os paineis exibiam valor em `Last/Max`, mas nenhuma curva.
- Havia somente um ponto recente em algumas series, insuficiente para desenhar uma linha com pontos ocultos.

## Causa raiz

- O `zabbix-server` estava ativo, mas usava o padrao de cinco pollers tradicionais.
- Quatro dos cinco pollers foram observados em ciclos anormalmente longos, entre aproximadamente 4 e 26 minutos.
- Logs mostraram timeouts recorrentes em dispositivos SNMP e scripts externos.
- ICMP e disponibilidade permaneciam atuais, enquanto uptime e contadores de interface acumulavam atraso de aproximadamente 13 minutos.
- O agrupamento do Grafana acrescentava poucos minutos, mas nao era a causa principal.

## Correcao

- Definido `StartPollers=20` no servidor.
- Mantido `Timeout=30` e todos os demais parametros.
- Configuracao validada antes da instalacao.
- `zabbix-server` reiniciado de forma controlada e confirmado ativo.
- Nenhum host, template, item, trigger ou dado do banco foi alterado.

## Resultado

- Vinte pollers confirmados em execucao.
- O atraso do contador Cisco caiu de aproximadamente 13 minutos para 14 a 23 segundos.
- Oito series testadas apresentaram seis pontos dentro da janela de 30 minutos.
- Curvas RX/TX voltaram a aparecer na dashboard com `from=now-30m`.
- A lacuna anterior ao reinicio permanece no historico porque representa ausencia real de coleta.

## Evidencia visual

- `docs/network/audits/evidence/2026-08-12-graficos-30m-apos-pollers.png`

## Backup e rollback

- Manifesto local: `.codex/backups/20260812-093507-zabbix-pollers/MANIFEST.md`
- Backup exato no servidor: `/root/codex-backups/20260812-093507-zabbix-pollers/zabbix_server.conf.before`
- O arquivo exato permanece no servidor com permissao restrita.

Para rollback, restaurar o arquivo anterior, validar a configuracao e reiniciar apenas `zabbix-server`, conforme o manifesto.

## Risco restante

Os logs ainda indicam dispositivos SNMP lentos ou intermitentes. A capacidade adicional absorveu a fila atual, mas os hosts problemáticos devem ser tratados individualmente para impedir novo crescimento da fila.
