# AGENTS - Speed.Internet

Contexto oficial deste projeto:

`C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet`

Separacao obrigatoria:

- Trabalhos de borda Cisco: usar `Cisco/`.
- Trabalhos de Zabbix: usar `Zabbix/`.
- Trabalhos de Grafana: usar `Grafana/`.

Procedimento padrao:

1. Identificar o assunto antes de executar comandos.
2. Usar a subpasta correta como contexto do atendimento.
3. Comecar auditoria em modo read-only.
4. Fazer backup/export antes de alterar equipamento, servidor, dashboard ou configuracao.
5. Nao registrar credenciais reais em documentacao, resposta final, commit, README ou log compartilhavel.
6. Separar comandos de auditoria dos comandos de alteracao.
7. Validar o servico real ao final e registrar a evidencia sanitizada.
8. Para criar ou atualizar manuais tecnicos, aplicar `docs/playbooks/external-research-learning-governance.md` e o procedimento central de pesquisa externa.

Rede Cisco:

- Consultar primeiro `Cisco/docs/network/README.md`, playbooks, configs e auditorias.
- Preservar historico de auditorias e mudancas da borda ASR.

Zabbix:

- Consultar primeiro `Zabbix/README.md` e `Zabbix/docs/network/configs/`.
- Validar HTTP/HTTPS, servicos Zabbix, banco, agente, logs e portas 10050/10051.

Grafana:

- Consultar primeiro `Grafana/README.md`.
- Validar dashboards, datasources, alertas e acesso web antes de concluir.
