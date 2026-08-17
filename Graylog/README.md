# Graylog Speed Internet

Central de logs para auditoria de CGNAT, PPPoE/RADIUS e equipamentos de rede.

## Arquitetura inicial

- Ubuntu Server 24.04 LTS.
- Graylog Open 7.1.
- Graylog Data Node gerenciando OpenSearch.
- MongoDB 8 para metadados.
- XFS dedicado em `/srv/graylog-data`.
- Horario do servidor em UTC.

O Cisco ASR exporta NAT HSL/NetFlow v9 para o coletor usando origem
`191.227.132.81`. O UFW aceita UDP 2055 somente dessa origem.

## Acesso e coleta

- Interface: `http://191.227.132.84:9000`
- Dados: `/srv/graylog-data`
- Entrada preparada: `Cisco CGNAT NetFlow`, UDP 2055
- Dashboard favorito: `CGNAT Forense ISP`
- Arquitetura: [docs/ARQUITETURA-CGNAT.md](docs/ARQUITETURA-CGNAT.md)
- Pesquisa: [docs/PESQUISA-CGNAT.md](docs/PESQUISA-CGNAT.md)
- Resposta a autoridade: [docs/PROCEDIMENTO-RESPOSTA-AUTORIDADE.md](docs/PROCEDIMENTO-RESPOSTA-AUTORIDADE.md)

O acesso administrativo e restrito por firewall. A porta de coleta aceita
somente o exportador Cisco cadastrado.
