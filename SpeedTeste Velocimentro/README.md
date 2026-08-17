# Ookla Speedtest Server — srvspeed

## Escopo

- Host: `srvspeed` (Debian 12)
- Domínio: `velocimentro.speedinternet.com.br`
- IPv4: `191.227.132.83/28`
- IPv6: `2804:979c:2000:482::83/64`
- VLAN: `482`

## Estado validado em 2026-07-20

- Daemon oficial Ookla instalado em `/opt/ookla` e executado pelo usuário restrito `ookla`.
- Serviço `ookla-server.service` habilitado no boot e ativo.
- TCP/UDP `5060` e `8080` escutando em IPv4 e IPv6 na VM.
- Certificado Let’s Encrypt válido para o domínio instalado no daemon.
- Renovação automática via `certbot.timer`; deploy hook copia certificado/chave com permissões restritas e reinicia o daemon.
- `certbot renew --dry-run --no-random-sleep-on-renew` aprovado.
- HTTPS externo na porta `5060` aprovado em IPv4 e IPv6.
- HTTPS externo nas portas `5060` e `8080` aprovado em IPv4 e IPv6 após a correção da borda.
- TCP externo `5060` e `8080` aprovado pelos endereços literais IPv4 e IPv6.
- Datagramas UDP de validação chegaram ao kernel da VM: +2 em IPv4 e +2 em IPv6, sem erro de recepção.

## Borda Cisco

ACLs corrigidas e salvas em 2026-07-20. A rede IPv4 de servidores `191.227.132.0/24` foi posicionada antes das negações genéricas; o host IPv6 `2804:979c:2000:482::83` recebeu permissões TCP/UDP 5060 e 8080 antes dos bloqueios. Evidências e rollback estão em `Cisco/.codex/backups/20260720-110655-ookla-acl-srvspeed/`.

O Server Tester oficial da Ookla não foi executado pelo navegador automatizado porque a navegação foi bloqueada pela política do ambiente. A submissão/cadastro do host na conta Ookla também não foi realizada e depende da conta de host da operadora.

## Rollback do servidor

1. Desabilitar e parar `ookla-server.service`.
2. Desabilitar a renovação específica e remover o certificado somente se ele não for usado por outro serviço.
3. Restaurar as configurações cobertas pelo backup pré-deploy.

Backup e manifesto: `Speed.Internet/.codex/backups/20260720-ookla-speedtest-predeploy/`.
