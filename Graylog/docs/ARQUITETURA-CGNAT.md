# Arquitetura de logs CGNAT

## Componentes

- Graylog Server 7.1: interface, processamento, streams e pesquisa.
- Graylog Data Node: OpenSearch gerenciado, com dados em `/srv/graylog-data/datanode`.
- MongoDB: metadados locais, exposto somente em `127.0.0.1:27017`.
- Journal: `/srv/graylog-data/journal`, limite de 50 GB e 72 horas.
- Entrada `Cisco CGNAT NetFlow`: UDP 2055, destinada ao NAT HSL/NetFlow do Cisco.

## Correlacao operacional

Para identificar um assinante em uma denuncia de abuso:

1. Pesquisar no NetFlow/HSL pelo IP publico, porta publica, protocolo e timestamp UTC.
2. Obter o IP privado CGNAT, a porta privada e o horario do mapeamento NAT.
3. Correlacionar o IP privado e o horario com accounting PPPoE/RADIUS.
4. Identificar usuario, sessao, NAS, inicio, fim e identificador do circuito.
5. Preservar a consulta e os registros relacionados como evidencia.

O NAT HSL resolve o mapeamento de portas. RADIUS/PPPoE resolve a identidade da
sessao. Um sem o outro nao e suficiente para atribuicao confiavel.

## Estado de ativacao

- Entrada criada e validada localmente com uma mensagem NetFlow v5.
- Cisco ASR exportando NAT HSL/NetFlow v9 para `191.227.132.84:2055/udp`.
- Origem fixada em `Port-channel3.482`, IP `191.227.132.81`.
- UFW permite UDP 2055 somente a partir de `191.227.132.81`.
- Graylog validado com campos de IP/porta original e traduzido, protocolo,
  evento NAT e timestamp.
- Eventos BPA usam o template NetFlow v9 `259`, com campos de inicio do bloco
  (`361`), passo (`363`) e quantidade de portas (`364`). A pesquisa forense
  compara a porta denunciada com o intervalo calculado do bloco.
- Taxa observada na ativacao: aproximadamente 1.300 a 1.500 eventos/s.

## Rotacao e retencao

- Um shard primario e nenhuma replica, pois existe somente um Data Node.
- Rotacao Time Size Optimizing entre 1 e 2 dias.
- O index set `CGNAT Forense - Retencao Anual` usa prefixo `cgnat` e limite de
  365 indices, com exclusao dos mais antigos.
- O volume ativo e `/dev/sdc1`, XFS, aproximadamente 15 TB, montado em
  `/srv/graylog-data`.
- O antigo `/dev/sdb1`, de aproximadamente 1 TB, permanece desmontado como
  rollback da migracao de storage.
- O limite de 365 indices e uma politica, nao uma garantia de 365 dias. A
  retencao efetiva depende do crescimento diario, do tamanho dos indices e da
  margem livre do volume.
- Medir diariamente `store size`, EPS, journal e dias cobertos. Alertar com
  antecedencia quando a projecao ficar abaixo de 365 dias.

## Base regulatoria

- A guarda de registros de conexao por provedor deve observar o prazo legal
  aplicavel, controles de acesso e preservacao da integridade.
- Quando a identificacao depender de endereco compartilhado, a porta logica de
  origem e o protocolo integram a chave tecnica da consulta.
- A entrega de dados deve seguir solicitacao formal valida e revisao juridica.
  Este documento nao substitui orientacao juridica.

## Validacao antes de producao

- Confirmar sincronismo NTP em UTC no Cisco, Graylog e fonte RADIUS.
- Confirmar template NetFlow v9/NAT HSL e campos de inside/outside local/global.
- Medir EPS, perdas, journal, CPU, memoria e crescimento diario por pelo menos 24 h.
- Criar stream e retencao exclusivos para CGNAT.
- Testar uma traducao NAT conhecida de ponta a ponta ate o assinante PPPoE.
- Documentar IP do exportador e regra UFW correspondente.
- Integrar e validar accounting PPPoE/RADIUS antes de declarar identificacao
  completa do assinante.
