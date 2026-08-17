# Speed - Issabel e GOIP

Data do registro: 2026-06-17

## Escopo

Ambiente de voz Speed envolvendo:

- Cisco ASR `asr.core`
- Issabel `191.227.132.17`
- GOIP4 `172.31.251.2`
- Ramais SIP/GOIP `9091`, `9092`, `9093`, `9094`
- Ramais de usuario validados: `1001`, `1005`, `1010`

Nao gravar senhas neste arquivo. Quando precisar acessar, usar as credenciais fornecidas pelo usuario no atendimento atual.

## Topologia validada

- Cisco SSH publico: `45.184.112.62`, porta `2222`.
- Cisco interface GOIP: `Port-channel3.460`, IP `172.31.251.1/24`, descricao `Goip`, sem ACL IPv4 bloqueando o trafego interno.
- GOIP: `172.31.251.2/24`, gateway `172.31.251.1`.
- Cisco interface Issabel: `Port-channel3.462`, IP `191.227.132.16/31`, descricao `vlan Issabel`.
- Issabel: `191.227.132.17/31`.
- Rota no Issabel para GOIP: `172.31.251.2 via 191.227.132.16 dev eth0 src 191.227.132.17`.
- Ping Issabel -> GOIP validado.
- Ping GOIP -> Issabel validado.
- Pacotes SIP REGISTER do GOIP chegaram no Issabel.

Conclusao da auditoria: o Cisco nao era o bloqueio do SIP GOIP/Issabel. O bloqueio estava no Fail2ban do Issabel.

## Correcao aplicada no Issabel

Problema encontrado:

- O IP `172.31.251.2` do GOIP estava banido no jail `asterisk` do Fail2ban.
- Chains afetadas: `f2b-asterisk-udp` e `f2b-asterisk-tcp`.
- Sintoma: GOIP enviava REGISTER para `191.227.132.17:5060`, mas o Issabel rejeitava antes do Asterisk.

Arquivo persistente criado:

```ini
/etc/fail2ban/jail.d/99-codex-goip-whitelist.conf
```

Conteudo:

```ini
[asterisk]
ignoreip = 127.0.0.1 45.184.0.0/16 172.31.251.2 191.227.132.0/23
```

Objetivo:

- GOIP `172.31.251.2` sempre liberado.
- Bloco Speed `191.227.132.0/23` liberado no jail Asterisk.

Backups criados no Issabel durante a intervencao:

- `/root/issabel.conf.codex-backup-20260617-105025`
- Outros backups temporarios com prefixo `/root/issabel.conf.codex-backup-*`

## Estado validado apos correcao

Fail2ban:

- `172.31.251.2` esta no `ignoreip`.
- `191.227.132.0/23` esta no `ignoreip`.
- Jail `asterisk` sem ban ativo para GOIP.

Asterisk:

- `9091` registrado a partir de `172.31.251.2`, status `OK (2 ms)`.
- `1001` registrado em `100.64.7.176`, status OK.
- `1005` registrado em `191.227.132.59`, status OK.
- `1010` registrado em `191.227.132.59`, status OK.

GOIP:

- Device GOIP4.
- IP `172.31.251.2`.
- SIP/VoIP status `Y` nas linhas 1 a 4.
- Linha 1: TIM BRASIL, sinal aproximado `20`.
- Linha 2: Claro, sinal aproximado `16`.
- Linha 3: Vivo, sinal aproximado `18`.
- Linha 4: Vivo, sinal aproximado `24`.
- `SMS/SMB login` aparece `N`; isso e separado do registro SIP e depende da configuracao de SMS/SMB/SMPP.

## Configuracao SIP conhecida

- GOIP em `SINGLE_MODE`.
- Servidor SIP/proxy/registrar: `191.227.132.17`.
- Peer principal registrado no Asterisk: `9091`.
- Tronco de saida ajustado no Asterisk para usar `SIP/9091`.
- Peers `9091`, `9092`, `9093`, `9094` foram adicionados em `/etc/asterisk/sip_additional.conf`.
- Dialplan/rota de saida alterado em `/etc/asterisk/extensions_additional.conf`:
  - `OUT_2 = SIP/9091`
  - `TDIAL_STRING=SIP/9091`

Atencao: os arquivos `sip_additional.conf` e `extensions_additional.conf` podem ser regenerados pelo FreePBX/Issabel. Se a GUI sobrescrever a configuracao, revisar os troncos/rotas pela interface do Issabel.

## Comandos uteis de validacao

No Issabel:

```bash
fail2ban-client get asterisk ignoreip
fail2ban-client status asterisk
iptables -L f2b-asterisk-udp -n --line-numbers
iptables -L f2b-asterisk-tcp -n --line-numbers
asterisk -rx 'sip show peers' | egrep '^(Name/username|1001|1005|1010|909[0-9])'
asterisk -rx 'sip show peer 9091'
asterisk -rx 'core show channels count'
grep -Ei '909[0-9]|172\.31\.251\.2|Registration|failed|wrong password|reject|peer' /var/log/asterisk/messages | tail -80
```

No GOIP:

```powershell
curl.exe -sS --max-time 15 -u usuario:senha "http://172.31.251.2/default/en_US/status.xml"
```

No Cisco:

```cisco
show ip interface brief | include Port-channel3.46
show running-config interface Port-channel3.460
show running-config interface Port-channel3.462
show ip arp 172.31.251.2
show ip arp 191.227.132.17
show ip cef 172.31.251.2 detail
show ip cef 191.227.132.17 detail
```

## Procedimento quando voltar a dar problema

1. Confirmar se `9091` esta registrado no Asterisk.
2. Confirmar se `172.31.251.2` continua no `ignoreip` do Fail2ban.
3. Confirmar se o GOIP mostra `l1_status_line` a `l4_status_line` como `Y`.
4. Confirmar rota Issabel -> GOIP e ping entre `191.227.132.17` e `172.31.251.2`.
5. Se chamada SIP estiver OK mas SMS nao, verificar a tela de SMS/SMB/SMPP do GOIP. O status `SMB login = N` nao indica falha de chamada SIP.

