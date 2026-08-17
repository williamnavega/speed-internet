# Auditoria geral - Cisco ASR asr.core

Data da coleta: 2026-06-16 12:02 BRT
Equipamento: Cisco ASR1002-X
IOS XE: 16.09.08 Fuji
Hostname: asr.core
AS BGP local: 275634

## Resumo executivo

O roteador esta operacional e sem sinais imediatos de sobrecarga: CPU IOS em torno de 10-14%, QFP em torno de 10-12%, memoria RP com 80% livre, fontes e chassis em estado ok. BGP IPv4 e IPv6 estao estabelecidos com os upstreams, com rotas default recebidas conforme a politica atual.

Os principais riscos estao em seguranca de acesso e higiene de configuracao:

1. Senhas locais e senha FTP estao em texto claro na configuracao.
2. SSH publico esta recebendo tentativas constantes de login externo.
3. ACL de borda IPv4 tem `permit ip any any` antes de bloqueios importantes, tornando varios denies posteriores inefetivos.
4. SNMP v2c com communities RO esta ativo.
5. Syslog/trap em nivel `debugging` pode gerar ruido e vazamento operacional.
6. Ha NAT estatico expondo portas administrativas/servicos internos para IPs publicos.
7. RADIUS tem volume relevante de timeouts/retransmissoes.

Nenhuma alteracao foi aplicada no equipamento durante a auditoria.

## Achados criticos

### 1. Credenciais em texto claro

Foram encontrados usuarios privilege 15 com `password 0`, senha de linha VTY em texto claro, `enable password` reversivel/legado, senha FTP e chaves RADIUS em texto claro.

Impacto: qualquer pessoa com acesso ao backup ou ao `show running-config` consegue recuperar credenciais administrativas e de integracao.

Recomendacao:

- Trocar usuarios locais para `secret` forte, preferencialmente `algorithm-type scrypt` se suportado.
- Remover usuarios compartilhados ou duplicados.
- Trocar `enable password` por `enable secret`.
- Remover `ip ftp password` ou usar SCP/SFTP com credencial propria.
- Rotacionar as senhas ja expostas.

### 2. SSH acessivel pela Internet e sob tentativa de brute force

O log mostra varias falhas de login vindas de IPs externos no `localport: 22`. Tambem ha sucesso do usuario administrativo usado nesta auditoria.

Impacto: risco alto de brute force, uso de senha vazada e acesso administrativo indevido.

Recomendacao:

- Aplicar ACL de gerenciamento nas linhas VTY com `access-class`, liberando apenas IPs de administracao confiaveis.
- Desabilitar SSH na porta 22 se a porta alternativa `2516` for a politica desejada.
- Usar chave SSH ou AAA centralizado para administradores.
- Configurar `login block-for` para bloquear tentativas repetidas.
- Evitar usuario compartilhado privilege 15.

### 3. ACL IPv4 de borda tem ordem perigosa

A ACL `ACL_FIREWALL_IN_IPV4`, aplicada inbound na interface de borda `TenGigabitEthernet0/2/0.806`, contem `permit ip any any` antes de regras como `deny tcp any any eq 22` e `deny tcp any any eq telnet`.

Impacto: denies abaixo do `permit ip any any` nao sao alcancados. Isso explica a exposicao observada de SSH pela Internet.

Recomendacao:

- Reordenar a ACL: primeiro permits especificos de gerenciamento/servicos, depois denies, depois permit final apenas se realmente necessario.
- Remover regras inefetivas abaixo do permit geral ou move-las para cima.
- Testar a ACL com plano de rollback antes de aplicar, para nao perder acesso remoto.

## Achados altos

### 4. SNMP v2c ativo

Ha SNMP communities RO configuradas via `snmp-server community`. O `show snmp group` confirma grupos v2c ativos.

Impacto: SNMP v2c usa community como senha simples e sem criptografia. Se exposto, pode vazar inventario, interfaces e trafego.

Recomendacao:

- Migrar para SNMPv3 authPriv.
- Se SNMPv2c precisar continuar, restringir por ACL de origem e trocar communities.
- Verificar se UDP/161 realmente nao esta acessivel pela borda depois da correcao da ACL.

### 5. NAT estatico expondo portas internas

Foram encontrados NATs estaticos para SSH, HTTP, RDP, Proxmox, MikroTik/Winbox e outros servicos internos publicados em IPs publicos.

Impacto: aumento de superficie de ataque em servidores internos e equipamentos de gerencia.

Recomendacao:

- Revisar cada publicacao NAT e manter somente o necessario.
- Proteger administracao por VPN/bastion.
- Restringir origem por ACL quando portas administrativas precisarem ficar publicas.

### 6. RADIUS com timeouts e retransmissoes

Counters desde o ultimo clear, ha 3w4d:

- Auth timeouts: 6050
- Accounting timeouts: 220338
- Accounting retransmissions: 195427
- Maximum response delay: 210313 ms
- Servidor `172.31.255.253` teve dead count relevante.

Impacto: pode causar demora em autenticacao PPPoE, falha de accounting e inconsistencias no sistema de assinantes.

Recomendacao:

- Verificar latencia/perda ate `172.31.255.253`.
- Conferir carga do servidor RADIUS/SGP.
- Revisar timers de accounting interim e volume de sessoes.
- Considerar redundancia real de RADIUS se houver apenas um backend efetivo.

## Achados medios

### 7. Syslog em nivel debugging

`logging trap debugging`, console/buffer em debugging.

Impacto: alto volume de logs, ruido operacional, possivel exposicao de dados sensiveis e maior custo em servidor syslog.

Recomendacao:

- Usar `logging trap informational` ou `warnings`, conforme operacao.
- Configurar `logging source-interface`.
- Habilitar syslog remoto confiavel e revisar tamanho do buffer.

### 8. Config diff entre running e startup

O diff `running-config` vs `startup-config` mostrou diferenca no certificado self-signed PKI. Nao apareceu diferenca operacional de interfaces/rotas/ACLs.

Impacto: baixo, mas vale manter backups consistentes.

Recomendacao:

- Guardar backup externo.
- Depois de validar mudancas planejadas, salvar com `write memory`.

### 9. BGP com rotas default apenas

IPv4:

- 45.184.112.61 AS269396 up 4d05h, recebendo 1 prefixo.
- 186.226.183.113 AS262999 up 4d06h, recebendo 1 prefixo.

IPv6:

- 2804:63FC::25 AS269396 up 4d05h, recebendo 1 prefixo.
- 2804:9E0:C000:60::1 AS262999 up 4d06h, recebendo 0 prefixo.

Impacto: parece coerente com desenho de default route, mas o peer IPv6 backup com 0 prefixo deve ser confirmado.

Recomendacao:

- Confirmar se o backup IPv6 deveria receber default.
- Revisar `maximum-prefix` tambem no peer IPv4 IVI e no peer IPv6 IVI, se aplicavel.
- Considerar filtros RPKI/prefix-list mais explicitos se a politica evoluir.

## Estado operacional

Hardware:

- ASR1002-X com chassis, RP, F0 e fontes P0/P1 ok.
- Configuration register 0x2102.
- Boot via `bootflash:asr1002x-universalk9.16.09.08.SPA.bin`.
- Smart Licensing desabilitado.

Performance:

- CPU IOS: 11% 5s, 14% 1min, 11% 5min na coleta.
- CPU platform: baixo, cores ate cerca de 14%.
- Memoria RP: 20% usada, 80% livre.
- QFP processing load: 12% 5s, 11% 1min, 11% 5min, 10% 60min.

Trafego/QFP:

- Aproximadamente 6.9 Gbps input/output no momento da coleta.
- Drops acumulados grandes em QoS policing, Null0, NAT, uRPF e ACL. Isso pode ser esperado pelo desenho, mas deve ser baselineado com counters zerados em janela controlada.

Interfaces:

- Port-channel3 LACP up com Te0/1/0 e Te0/3/0 bundled.
- Te0/2/0.806 up/up como link Unir_Telecom e IP publico de acesso.
- Varias subinterfaces antigas aparecem como `deleted/down`; avaliar limpeza se nao forem referencias historicas necessarias.

CGN/NAT:

- Total de traducoes NAT observado: aproximadamente 560 mil.
- Pool `CGN_SPEED` com 66 de 256 enderecos alocados no momento.
- Drops NAT acumulados altos, sem falha de alocacao de port-block reportada.

## Prioridade sugerida

1. Criar backup externo e validar acesso alternativo antes de mudancas.
2. Corrigir acesso administrativo: ACL VTY, remover porta 22 publica, trocar senhas, criar usuarios individuais.
3. Corrigir ordem da ACL `ACL_FIREWALL_IN_IPV4`.
4. Revisar SNMP e NATs estaticos expostos.
5. Investigar RADIUS timeouts.
6. Ajustar logging e monitoramento.
7. Planejar upgrade IOS XE para release recomendada pela Cisco, validando licencas e compatibilidade.

## Arquivos gerados

- `01-config-hardware.txt`: configuracao bruta, startup, versao e inventario.
- `02-interfaces-routing-bgp.txt`: interfaces, rotas e BGP.
- `03-security-services-logs.txt`: AAA, SSH, ACLs, SNMP, NAT, RADIUS e logs.
- `04-health-performance.txt`: CPU, memoria, QFP, boot e filesystem.
- `05-config-diff.txt`: diferencas entre startup e running.
- `*.redacted.txt`: copias sanitizadas para compartilhamento.

