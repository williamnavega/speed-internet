# Pesquisa CGNAT

## Dashboard

Abra `Dashboards > CGNAT Forense ISP`. A visao de uma hora contem:

- total de registros;
- volume por horario;
- distribuicao por protocolo;
- tipos de evento NAT;
- IPs publicos mais utilizados;
- IPs privados CGNAT mais ativos;
- tabela dos registros recentes.

O usuario interno `admin` do Graylog e somente leitura e nao aceita alteracao
de pagina inicial. O dashboard foi marcado como favorito. Um usuario operacional
local pode usar esse dashboard como `startpage`.

## Chave de pesquisa

Uma consulta forense deve receber:

- IP publico;
- porta logica publica;
- protocolo;
- data e hora com fuso horario.

Converta o horario informado para UTC e comece com uma janela de cinco minutos
antes e depois. Exemplo:

```text
cgnat_ip_publico:"191.227.133.28" AND
cgnat_porta_publica:443 AND
cgnat_protocolo:"TCP"
```

## Pesquisa salva

Abra `Search > Load > Consulta Forense CGNAT`. A pesquisa inicia com:

```text
cgnat_ip_publico:"0.0.0.0" AND
cgnat_porta_publica:0 AND
cgnat_protocolo:"TCP"
```

1. Substitua `0.0.0.0` pelo IP publico informado.
2. Substitua `0` pela porta logica publica de origem.
3. Confirme `TCP`, `UDP` ou o protocolo fornecido.
4. No seletor de tempo, use intervalo absoluto em UTC. Comece cinco minutos
   antes e termine cinco minutos depois do horario informado.
5. Execute a pesquisa e confira IP privado, porta privada, horario e eventos de
   criacao/encerramento.

O Graylog Open nao oferece parametros dinamicos em formulario. Esse recurso e
exclusivo da edicao Enterprise; por isso a pesquisa salva usa valores neutros
que precisam ser substituidos antes da execucao.

Para buscar o cliente CGNAT retornado:

```text
cgnat_ip_privado:"100.64.10.20"
```

## Consulta BPA

Com BPA, uma porta publica pertence a um bloco alocado ao assinante. Pesquise
simultaneamente pelo IP publico, protocolo, horario e intervalo que contem a
porta informada na denuncia.

Exemplo para a porta publica `15443`:

```text
cgnat_finalidade:"alocacao_bloco_bpa_forense" AND
cgnat_ip_publico:"191.227.133.28" AND
cgnat_protocolo:"TCP" AND
cgnat_bloco_porta_inicio:[* TO 15443] AND
cgnat_bloco_porta_fim:[15443 TO *]
```

Restrinja o seletor de tempo da interface ao horario da ocorrencia. O evento
`1` aloca o bloco e o evento `2` o libera. Correlacione o IP privado encontrado
com o accounting RADIUS/PPPoE no mesmo intervalo.

## Campos

| Campo | Uso |
| --- | --- |
| `timestamp` | Horario de recebimento normalizado |
| `cgnat_evento_epoch_ms` | Horario informado pelo evento NAT |
| `cgnat_ip_publico` | Endereco traduzido |
| `cgnat_porta_publica` | Porta logica traduzida |
| `cgnat_ip_privado` | Endereco do cliente no pool CGNAT |
| `cgnat_porta_privada` | Porta de origem antes da traducao |
| `cgnat_protocolo` | TCP, UDP ou outro protocolo |
| `cgnat_evento_codigo` | Criacao, encerramento ou tipo exportado |
| `cgnat_exportador` | Equipamento que enviou o registro |
| `cgnat_bloco_porta_inicio` | Primeira porta publica do bloco BPA |
| `cgnat_bloco_porta_fim` | Ultima porta publica do bloco BPA |
| `cgnat_bloco_porta_passo` | Passo entre portas do bloco |
| `cgnat_bloco_portas_quantidade` | Quantidade de portas alocadas |

O resultado CGNAT deve ser correlacionado com o accounting PPPoE/RADIUS no
mesmo horario. Sem essa correlacao, o registro nao identifica sozinho o
assinante ou contrato.
