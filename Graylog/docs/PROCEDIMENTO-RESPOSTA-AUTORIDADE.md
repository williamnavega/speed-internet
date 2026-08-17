# Procedimento de resposta a autoridade

## Recebimento

1. Registrar numero do oficio/processo, autoridade, data, operador e prazo.
2. Validar a base legal e a abrangencia com o responsavel juridico.
3. Exigir IP publico, porta logica de origem, protocolo, data, hora e fuso.
4. Nao pesquisar nem divulgar dados por pedido informal.

## Consulta tecnica

1. Converter o horario para UTC e registrar a conversao.
2. Pesquisar no stream `CGNAT Forense ISP` por IP publico, porta, protocolo e
   janela inicial de mais ou menos cinco minutos.
3. Conferir eventos de criacao e encerramento da traducao.
4. Obter IP e porta privados, exportador e horario do evento.
5. Correlacionar o IP privado com o accounting PPPoE/RADIUS vigente naquele
   instante: usuario, NAS, inicio, fim, identificador de sessao e circuito.
6. Se houver mais de um resultado, ampliar a evidencia; nao escolher por
   aproximacao.

## Preservacao

1. Exportar apenas os registros abrangidos pela solicitacao.
2. Registrar consulta, periodo, operador, total de resultados e identificadores.
3. Gerar hash SHA-256 do arquivo exportado e preservar o original sem edicao.
4. Manter acesso restrito, trilha de custodia e canal autorizado de entrega.
5. Registrar quem aprovou e quem recebeu.

## Limite atual

O Graylog recebe e normaliza o mapeamento NAT do Cisco. A integracao de
accounting PPPoE/RADIUS ainda precisa ser concluida e validada de ponta a ponta.
Enquanto isso, a plataforma localiza o IP privado/sessao tecnica, mas nao deve
ser apresentada como identificacao completa do assinante.
