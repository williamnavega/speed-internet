# Pesquisa externa para manuais Speed.Internet

## Escopo

Este playbook aplica o procedimento central de pesquisa externa e aprendizado tecnico aos manuais e runbooks do projeto Speed.Internet, incluindo:

- Cisco ASR/borda;
- Datacom agregacao/core;
- BGP, IPv4, IPv6, RPKI, IRR, DNS, PPPoE, CGNAT e ACLs;
- Zabbix, Grafana, SNMP, MIBs, templates e observabilidade;
- Issabel, GOIP e integracoes relacionadas quando o atendimento cruzar rede e monitoramento.

## Procedimento obrigatorio

Antes de criar ou atualizar manual tecnico da Speed:

1. Leia `C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\_CODEX_CENTRAL\procedures\governance\external-research-learning-governance.md`.
2. Confirme o equipamento, produto, sistema e versao real quando o manual envolver comando.
3. Pesquise fontes oficiais e pelo menos uma segunda referencia confiavel.
4. Valide comandos na documentacao da versao real antes de aplicar em producao.
5. Use foruns e videos apenas como apoio, nunca como verdade final isolada.
6. Inclua pre-check, impacto, validacao e rollback.
7. Registre fontes em tabela com data de acesso.
8. Nao salve credenciais, prints sensiveis, configuracoes completas de terceiros ou copia integral de fonte externa.

## Fontes mais provaveis para Speed

Para rede e BGP:

- Cisco Documentation;
- Datacom Support;
- MikroTik Documentation;
- RFC Editor e IETF;
- NIC.br, IX.br, Ceptro.br e OpenCDN;
- LACNIC, RIPE NCC, APNIC, ARIN, AFRINIC e NANOG;
- MANRS, PeeringDB, RPKI e BCOPs reconhecidas.

Para monitoramento:

- Zabbix Documentation, Zabbix Blog e templates oficiais;
- Grafana Documentation;
- Prometheus e OpenTelemetry;
- documentacao oficial SNMP/MIB dos fabricantes.

## Criterio de producao

Comando que altera Cisco, Datacom, MikroTik, Zabbix, Grafana, servidor ou integracao so pode virar procedimento de producao quando houver:

- fonte oficial da versao;
- segunda referencia confiavel;
- backup/export;
- rollback;
- validacao pos-mudanca;
- evidencia sanitizada.

Se algum item faltar, registrar como pendencia e nao tratar como procedimento aprovado.
