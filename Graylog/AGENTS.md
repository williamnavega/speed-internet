# AGENTS - Speed.Internet Graylog

Raiz oficial:

`C:\Projeto Desenvolvimento\PROJETOS DESENVOLVIMENTO\Speed.Internet\Graylog`

## Regras

1. Auditar o servidor e os coletores em modo somente leitura antes de alterar.
2. Criar backup e rollback em `.codex/backups/` antes de configuracao, atualizacao ou mudanca de entrada.
3. Segredos ficam somente em `.codex/private/` ou no cofre operacional; nunca em docs, logs compartilhados ou respostas.
4. O disco do sistema e `/dev/sda`; o volume ativo de logs e `/dev/sdc1` (XFS, aproximadamente 15 TB), montado por UUID em `/srv/graylog-data`. O antigo `/dev/sdb1` fica desmontado para rollback.
5. MongoDB e comunicacao interna do Data Node nao devem ser expostos publicamente.
6. Mudancas no Cisco ASR pertencem ao projeto `Speed.Internet\Cisco` e exigem backup/rollback separado.
7. Toda entrada deve ser validada com mensagem real, campos extraidos, timestamp UTC e pesquisa pela interface.
8. Nao habilitar coleta de alta escala sem medir EPS, uso de disco, journal, CPU e perdas.
