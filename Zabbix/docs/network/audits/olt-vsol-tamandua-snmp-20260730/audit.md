# Auditoria SNMP - OLT VSOL Tamandua

Data local: 2026-07-30 11:35 America/Bahia

Escopo:
- Host Zabbix/Grafana relacionado a OLT VSOL `172.16.20.2`.
- Diagnostico read-only de SNMP sem salvar credenciais reais.
- Evidencias sanitizadas para continuidade operacional.

## Resumo executivo

O host da OLT ja existe no Zabbix e esta ativo, mas a disponibilidade SNMP atual esta indisponivel por timeout em `172.16.20.2:161`.

A OLT responde por gerencia interativa, e a configuracao lida no equipamento mostra SNMP habilitado, community RO/RW configuradas e regra de acesso SNMP permitida. A partir do ambiente disponivel, testes UDP/SNMP nao receberam resposta. O sintoma mais provavel e processo SNMP/UDP da OLT sem resposta ou bloqueio no caminho ate UDP/161, e nao ausencia do host no Zabbix.

## Evidencias Zabbix

- Host encontrado: `OLT Vsol Tamandua`.
- Hostid: `10699`.
- Interface SNMP: `172.16.20.2:161`.
- Status do host: ativo.
- Templates associados observados:
  - `ICMP Ping`
  - `Next EPON VSOL`
  - `NEX_VSOL_EPON_V1.1`
  - `UP-ISP-Modulo SNMP Generico v1.0.2`
- Erro de disponibilidade SNMP observado na interface do Zabbix:
  - `Timeout while connecting to "172.16.20.2:161".`
- Itens observados:
  - 232 itens totais.
  - 223 itens SNMP.
  - 2 itens nao suportados, ambos relacionados a potencia RX de ONUs descobertas com identificador nulo.
- Dados recentes/antigos:
  - Itens principais SNMP tinham ultima coleta antiga.
  - Item interno de disponibilidade SNMP indicava estado atual indisponivel.

## Evidencias de conectividade

- `172.16.20.2` acessivel pela VPN disponivel na estacao de operacao.
- TCP/22 aberto.
- TCP/23 aberto.
- TCP/443 aceitou conexao, mas a navegacao/handshake ficou instavel.
- TCP/80 fechado.
- Testes SNMP UDP/161 a partir do ambiente disponivel nao retornaram resposta.

Observacao: TCP/161 fechado nao e conclusivo para SNMP, pois SNMP usa UDP/161.

## Evidencias OLT

Leitura CLI sanitizada indicou:

- Hostname: `OLT_Tamandua`.
- IP de gerencia observado: `172.16.20.2/30`.
- Gateway observado: `172.16.20.1`.
- Lista de acesso de gerencia habilitada.
- Acesso SNMP permitido na lista de acesso.
- Servidor SNMP iniciado.
- Community read-only configurada.
- Community read-write configurada.

A tela web de SNMP tambem mostra communities SNMP v1/v2 cadastradas.

## Diagnostico

O problema atual nao parece ser:

- Host ausente no Zabbix.
- Interface SNMP ausente no host.
- Template SNMP ausente.
- Community inexistente na OLT.
- SNMP desabilitado na configuracao lida.

Hipoteses mais provaveis:

- Processo SNMP da OLT travado ou sem resposta em UDP/161.
- Bloqueio/filtragem UDP/161 no caminho entre Zabbix e a OLT.
- Inconsistencia temporaria do firmware apos mudanca operacional recente.

## Complemento Cisco e hosts SNMP

Consulta read-only na lista de hosts do Zabbix mostrou 12 hosts SNMP monitorados nesta instalacao. Os indisponiveis no momento da leitura eram:

- `OLT Cianet Trapia` em `172.16.30.2:161`: timeout SNMP.
- `OLT Vsol Tamandua` em `172.16.20.2:161`: timeout SNMP.
- `SW CRS` em `172.17.241.2:161`: timeout SNMP.
- `SW OLT` em `172.17.241.2:161`: timeout SNMP.

Hosts SNMP disponiveis observados no mesmo Zabbix:

- `CISCO` em `100.117.117.2:161`.
- `OLTFiberhome.` em `192.168.200.250:161`.
- `OLT Vsol Alianca` em `172.16.10.2:161`.
- `OLT Vsol Caicara` em `10.255.255.10:161`.
- `OLT Vsol Coracao de Maria` em `172.16.11.2:161`.
- `OLT Vsol Gpon - Umburanas - Malhador . R. do Peixe` em `172.16.13.2:161`.
- `OLT Vsol Sao Roque` em `172.16.12.2:161`.
- `SW-DATACOM - CORE SPEEDNET` em `172.22.250.2:161`.

Evidencias read-only no Cisco:

- `172.16.20.2` possui rota connected via `Port-channel3.200`.
- `Port-channel3.200` tem IP `172.16.20.1/30` e nao possui ACL inbound/outbound aplicada.
- ARP para `172.16.20.2` presente em `Port-channel3.200`.
- `172.17.241.2` possui rota connected via `Port-channel3.900`.
- `Port-channel3.900` tem IP `172.17.241.1/30` e nao possui ACL inbound/outbound aplicada.
- ARP para `172.17.241.2` presente em `Port-channel3.900`.
- `172.16.30.2` nao possui rota especifica na tabela do Cisco consultado.
- CEF para `172.16.30.2` caiu na rota default via `Port-channel3.806`.
- Nao havia ARP para `172.16.30.2`.
- `Port-channel3.465`, VLAN publica do Zabbix, tem IP `191.227.132.4/31` e nao possui ACL inbound/outbound aplicada.
- `ACL_FIREWALL_IN_IPV4` possui bloqueios SNMP genericos, mas estava aplicada inbound em interfaces externas como `Port-channel3.806`, nao nas subinterfaces diretamente conectadas `Port-channel3.200`, `Port-channel3.900` ou `Port-channel3.465`.

Conclusao do complemento:

- Nao ha evidencia de bloqueio Cisco geral de SNMP entre o Zabbix e as OLTs/switches internos.
- Para `172.16.20.2`, o Cisco conhece a rota, tem ARP e nao tem ACL na interface; o timeout aponta mais para SNMP no equipamento/caminho local do equipamento.
- Para `172.17.241.2`, o Cisco conhece a rota, tem ARP e nao tem ACL na interface; o timeout aponta mais para SNMP/firewall do proprio Mikrotik/host ou duplicidade de cadastro no Zabbix.
- Para `172.16.30.2`, ha indicio forte de problema de roteamento/IP/VLAN: o Cisco consultado nao tem rota especifica nem ARP para esse destino.

## Complemento coletor `191.227.132.9`

O usuario informou que a coleta foi colocada no IP `191.227.132.9` para validar o caminho pelo segmento `172.17.241.2/30`.

Evidencias read-only:

- TCP/22 de `191.227.132.9` respondeu aberto a partir da estacao de operacao.
- Tentativa SSH para `191.227.132.9` fechou antes de banner/autenticacao, indicando recusa por servico/regra/origem e nao erro de senha.
- TCP/22 de `172.17.241.2` tambem respondeu aberto a partir da estacao de operacao.
- Tentativa SSH para `172.17.241.2` fechou antes de banner/autenticacao.
- Teste TCP local para `172.17.241.2:161` nao respondeu; observacao: SNMP usa UDP, entao isso e apenas indicio complementar.
- Cisco possui rota estatica `191.227.132.9/32` via `172.17.241.2`.
- CEF para `191.227.132.9/32` usa next-hop `172.17.241.2` em `Port-channel3.900`.
- ARP para `172.17.241.2` presente em `Port-channel3.900`.
- `Port-channel3.900` tem IP `172.17.241.1/30` e nao possui ACL inbound/outbound.
- Ping do Cisco para `191.227.132.9` respondeu 100% no teste executado.

Conclusao do complemento:

- O caminho Cisco ate o coletor `191.227.132.9` via `172.17.241.2/30` esta roteado e responde ICMP.
- Para usar `191.227.132.9` como ponto de coleta SNMP/Zabbix Proxy, a pendencia principal e validar o servico de coleta dentro do host, pois o SSH publico fechou antes de autenticar a partir da estacao de operacao.
- Se o coletor for um Zabbix Proxy, os hosts que devem ser coletados por ele precisam estar associados ao proxy no frontend do Zabbix; caso contrario o Zabbix Server continuara tentando consultar diretamente pelos caminhos antigos.
- `172.16.30.2` continua exigindo correcao de rota/VLAN/IP, pois no Cisco consultado nao existe rota especifica para esse destino.

## Recuperacao observada - `OLT Vsol Tamandua`

Evidencia visual enviada pelo operador em 2026-07-30 mostrou o host `OLT Vsol Tamandua` com:

- Interface `172.16.20.2:161`.
- Status do host `Ativo`.
- Badge SNMP verde.
- Campo de informacao sem erro.

Conclusao:

- A comunicacao SNMP do Tamandua voltou a aparecer como disponivel no Zabbix.
- A acao corretiva foi externa ao Codex; nenhuma credencial ou alteracao foi registrada por Codex.

## Diagnostico complementar - `OLT Vsol Caicara`

O operador informou que `OLT Vsol Caicara` ainda nao esta coletando.

Evidencias read-only no Zabbix:

- Host: `OLT Vsol Caicara`.
- Hostid: `10695`.
- Interface SNMP: `10.255.255.10:161`.
- Status do host: ativo.
- Templates associados:
  - `ICMP Ping`
  - `Next EPON VSOL`
  - `NEX_VSOL_EPON_V1.1`
  - `UP-ISP-Modulo SNMP Generico v1.0.2`
- Tooltip de disponibilidade SNMP:
  - Status: indisponivel.
  - Erro: timeout ao conectar em `10.255.255.10:161`.
- Em Dados recentes:
  - `Disponibilidade do SNMP`: indisponivel.
  - `ICMP ping`: up.
  - `ICMP loss`: 0%.
  - Itens SNMP de interfaces apresentavam coletas antigas/parciais.

Evidencias read-only de conectividade:

- Ping a `10.255.255.10`: respondeu 3/3 a partir da estacao de operacao.
- TCP/22: aberto.
- TCP/23: aberto.
- TCP/443: aberto.
- TCP/80: sem resposta no teste.
- TCP/161: sem resposta; observacao: SNMP usa UDP/161, entao TCP/161 e apenas indicio complementar.

Evidencias read-only no Cisco:

- `10.255.255.10` possui rota connected em `10.255.255.0/24`.
- CEF para `10.255.255.10` attached em `Port-channel3.103`.
- ARP para `10.255.255.10` presente em `Port-channel3.103`.
- `Port-channel3.103` tem IP `10.255.255.1/24`.
- `Port-channel3.103` nao possui ACL inbound/outbound aplicada.

Conclusao do Caicara:

- Nao ha evidencia de bloqueio Cisco para `10.255.255.10`.
- O host esta acessivel por ICMP e gerencia TCP, mas o SNMP UDP usado pelo Zabbix esta indisponivel por timeout.
- A causa mais provavel e servico SNMP travado/desabilitado na OLT, community/ACL SNMP local da OLT divergente, ou o host ainda nao associado ao novo caminho de coleta/proxy quando esse for o desenho operacional.

Proximo passo recomendado para Caicara:

1. Fazer backup/export da configuracao da OLT antes de qualquer alteracao.
2. Validar na OLT se `snmp-server` esta habilitado e se a community RO usada pelo Zabbix existe.
3. Validar se a lista de acesso SNMP local da OLT permite o IP do Zabbix Server ou do coletor/proxy definido.
4. Se a configuracao estiver correta, tentar reinicio/toggle apenas do servico SNMP da OLT.
5. Se nao houver comando seguro, considerar reboot da OLT somente em janela.
6. Validar no Zabbix se `zabbix[host,snmp,available]` volta para disponivel e se os itens SNMP atualizam.

## Proximo passo recomendado

Antes de qualquer alteracao:

1. Confirmar janela/autorizacao para intervencao no equipamento.
2. Fazer backup completo sanitizado da configuracao ou exportacao operacional disponivel.
3. Para `172.16.20.2`, tentar primeiro reinicio/toggle apenas do servico SNMP, se o firmware oferecer comando seguro.
4. Para `172.17.241.2`, validar SNMP/firewall no Mikrotik e corrigir duplicidade se os hosts `SW CRS` e `SW OLT` representarem o mesmo equipamento.
5. Para `172.16.30.2`, corrigir primeiro rota/VLAN/IP antes de mexer em template ou community SNMP.
6. Se nao houver comando de reinicio SNMP, considerar reboot do equipamento somente em janela, pois pode impactar clientes.
7. Validar no Zabbix se `zabbix[host,snmp,available]` volta para disponivel e se os itens SNMP atualizam.

## Rollback planejado para proxima etapa

Se houver toggle de SNMP:

1. Registrar estado anterior.
2. Reaplicar o estado anterior se a coleta nao voltar ou se houver efeito colateral.
3. Se a mudanca ficar instavel, desfazer a alteracao e escalar para janela de reboot.

Se houver reboot autorizado:

1. Confirmar caminho de acesso de retorno.
2. Registrar uptime e configuracao antes do reboot.
3. Acompanhar retorno de ping, SSH/Telnet/Web e SNMP.
4. Se nao retornar, acionar acesso local/operacional conforme procedimento da rede.

## Pendencias

- Sem acesso SSH valido ao servidor Zabbix para testar SNMP diretamente a partir do servidor.
- Sem autorizacao explicita ainda para alterar configuracao ou reiniciar servico/equipamento.
- Validacao operacional final no Zabbix ainda pendente.
