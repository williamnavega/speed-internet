Mudanca aplicada em 2026-07-04 19:47 BRT no Cisco ASR Speed.

Problema observado:
- Latencia para o peer direto da VLAN 806 (45.184.112.61) estava alta: min/avg/max = 34/43/52 ms.
- Port-channel3 estava em 20G fisico, mas a saida estava concentrada no membro Te0/3/0 (~9,75G), enquanto Te0/1/0 estava com 0 bps de saida.
- Datacom informado pelo operador: link-aggregation lag 1 mode active com ten-gigabit-ethernet-1/1/1 e 1/1/3.

Config anterior relevante:
port-channel mc-lag
port-channel load-balancing vlan-manual
port-channel load-balance-hash-algo src-dst-ip

Comandos aplicados:
configure terminal
 no port-channel load-balancing vlan-manual
 port-channel load-balance-hash-algo src-dst-ip
end

Validacao apos aplicar:
- Config ativa:
  port-channel mc-lag
  port-channel load-balance-hash-algo src-dst-ip
- Ping para 45.184.112.61 apos ajuste: 20/20, min/avg/max = 2/2/2 ms.
- Ping para 45.184.112.61 apos salvar: 20/20, min/avg/max = 2/2/3 ms.
- BGP IPv4 com 45.184.112.61 permaneceu estabelecido.
- BGP IPv6 com 2804:63FC::25 permaneceu estabelecido.
- Te0/1/0 passou a transmitir trafego; media de 5 minutos subiu para ~1.19G apos alguns instantes.
- Te0/3/0 reduziu media de saida de ~9.75G para ~8.74G no momento da validacao. A media e de 5 minutos e continua ajustando com o tempo.
- write memory executado com [OK].

Rollback:
configure terminal
 port-channel load-balancing vlan-manual
 port-channel load-balance-hash-algo src-dst-ip
end
write memory
