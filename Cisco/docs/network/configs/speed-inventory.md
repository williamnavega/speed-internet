# Speed - Inventario de IPs e equipamentos

Data do registro: 2026-06-17

Fonte original: `C:/Users/willi/Downloads/ALOCACAO DE IP.xlsx`.

Este arquivo e sanitizado: senhas, tokens e logins vindos da planilha foram removidos. Segredos ficam no cofre DPAPI local quando explicitamente registrados.

## Segredos registrados

| ID | Equipamento | IP | Usuario | Protecao |
|---|---|---:|---|---|
| `speed/datacom/172.22.250.2` | Datacom | `172.22.250.2` | `william` | Windows DPAPI CurrentUser |

## Abas da planilha

| Aba | Linhas preenchidas |
|---|---:|
| `OLT Vsol - Pon01 P. CeguinhoPai` | 31 |
| `OLT Vsol - Pon02 MamotaPapagaio` | 31 |
| `OLT Vsol - Pon03 Caicara - Vlan` | 32 |
| `OLT Vsol - Pon04 AliancaC. de M` | 32 |
| `OLT Vsol - Pon03 C. de Maria - ` | 31 |
| `OLT Vsol - Pon04 C. de Maria - ` | 32 |
| `OLT Malhador - Pon01 Malhador -` | 32 |
| `OLT Malhador - Pon04 Pista - Vl` | 32 |
| `Ativos Fiberhome Vlan 1000` | 30 |
| `Ativos Fiberhome Vlan 2000` | 30 |
| `Vlan Rede Pau Ferro` | 30 |
| `Vlan Rede MutucaConceição` | 30 |
| `Vlan Rede Tingui Via Pau Ferro` | 30 |
| `Rede com a Torre Ipirá (garagem` | 31 |
| `Rede Ether 3 - Switch Torre Ipi` | 32 |
| `Vlan 122- Pon 2 São Roque` | 32 |
| `Rede Ether 2 - Serra das Vacas ` | 32 |
| `Rede Najila - 243` | 32 |
| `Rede Tam. Divanilson J. Velho I` | 31 |
| `Rede Lagoa do Sitio Vlan 102` | 32 |
| `Trapiá - 245 - Vlan 141` | 32 |
| `Passaginha - Vlan 142` | 32 |
| `Trapiá - Vlan 143` | 32 |
| `Rede Tingui 247` | 32 |
| `Rede Joao Velho 2-3-4 - 246` | 32 |
| `Rede Vida Nova 249` | 33 |
| `Rede S. V. - Caldeirao 250` | 32 |
| `Rede Papo 10 251` | 32 |
| `Rede Dom Mathias 252` | 32 |
| `Rede Jurema  Bela Vista  Tamand` | 32 |
| `Rede Mamota  Caicara 255` | 32 |
| `Anotações` | 78 |
| `Ips Speed` | 257 |

## Entradas principais

| IPs | Descricao | Origem |
|---|---|---|
| - | Rede OLT Vsol - Pon 03 - Vlan 103 | `OLT Vsol - Pon03 Caicara - Vlan linha 1` |
| - | Rede OLT Vsol - Pon 04 - Vlan 104 | `OLT Vsol - Pon04 AliancaC. de M linha 1` |
| - | Rede OLT Vsol - Pon 04 - Vlan 114 | `OLT Vsol - Pon04 C. de Maria -  linha 1` |
| - | OLT Malhador - Pon04 Pista - Vlan 134 | `OLT Malhador - Pon01 Malhador - linha 1` |
| - | OLT Malhador - Pon04 Pista - Vlan 134 | `OLT Malhador - Pon04 Pista - Vl linha 1` |
| `10.134.134.1`, `10.134.134.32` | 10.134.134.1 / Gateway / 10.134.134.32 | `OLT Malhador - Pon04 Pista - Vl linha 5` |
| `192.168.201.0/24` | Ativos Fiberhome Vlan 1000 - 192.168.201.0/24 | `Ativos Fiberhome Vlan 1000 linha 1` |
| `192.168.202.0/24` | Ativos Fiberhome Vlan 2000 - 192.168.202.0/24 | `Vlan Rede Pau Ferro linha 1` |
| - | Rede Papo 10 - Vlan 101 - Fiberhome | `Vlan Rede MutucaConceição linha 1` |
| `192.168.204.34`, `192.168.204.5`, `192.168.204.63`, `192.168.204.92` | 192.168.204.5 / Switch Giga da OLT Papo 10 / 192.168.204.34 / 192.168.204.63 / 192.168.204.92 | `Vlan Rede MutucaConceição linha 8` |
| `192.168.205.0/24` | Ativos Fiberhome Vlan 2000 - 192.168.205.0/24 | `Vlan Rede Tingui Via Pau Ferro linha 1` |
| - | Rede Riacho do Sitio Vlan 102 - Fiberhome | `Rede Ether 3 - Switch Torre Ipi linha 1` |
| `10.240.240.10` | 10.240.240.10 / Switch Vlan Serra das Vacas | `Rede Ether 2 - Serra das Vacas  linha 14` |
| `10.250.250.1`, `10.250.250.33`, `10.250.250.65` | 10.250.250.1 / Gateway - Concentrador / 10.250.250.33 / 10.250.250.65 | `Rede S. V. - Caldeirao 250 linha 5` |
| `10.251.251.1`, `10.251.251.33` | 10.251.251.1 / Gateway - Concentrador / 10.251.251.33 | `Rede Papo 10 251 linha 5` |
| `10.252.252.1`, `10.252.252.33`, `10.252.252.65` | 10.252.252.1 / Gateway - Concentrador / 10.252.252.33 / 10.252.252.65 | `Rede Dom Mathias 252 linha 5` |
| `10.253.253.1`, `10.253.253.33` | 10.253.253.1 / Gateway - Concentrador / 10.253.253.33 / Cliente Roberta Caldeirão do Gado | `Rede Jurema  Bela Vista  Tamand linha 5` |
| `10.255.255.1`, `10.255.255.129`, `10.255.255.161`, `10.255.255.193`, `10.255.255.33`, `10.255.255.65`, `10.255.255.97` | 10.255.255.1 / Gateway - Concentrador / 10.255.255.33 / 10.255.255.65 / 10.255.255.97 / 10.255.255.129 / 10.255.255.161 / AP 01 Fiuza - Pai Miguel / 10.255.255.193 | `Rede Mamota  Caicara 255 linha 5` |
| `10.255.255.101`, `10.255.255.133`, `10.255.255.165`, `10.255.255.197`, `10.255.255.37`, `10.255.255.5`, `10.255.255.69` | 10.255.255.5 / OLT Aliança / 10.255.255.37 / Daiane Papagaio / 10.255.255.69 / Pedro - Faz Santa Helena / 10.255.255.101 / 10.255.255.133 / Hildeberto - Fiuza / 10.255.255.165 / AP PTP Pai Miguel / 10.255.255.197 / Antonia -  C.Maria | `Rede Mamota  Caicara 255 linha 9` |
| `10.255.255.10`, `10.255.255.106`, `10.255.255.138`, `10.255.255.170`, `10.255.255.202`, `10.255.255.42`, `10.255.255.74` | 10.255.255.10 / OLT CAICARA / 10.255.255.42 / Leticia - Caicara I / 10.255.255.74 / Cliente PTP Elson Genipapo / 10.255.255.106 / 10.255.255.138 / [credencial removida] / 10.255.255.170 / Donata - L. do Barro/Fiuza / 10.255.255.202 / Alaide | `Rede Mamota  Caicara 255 linha 14` |
| - | Switch Serra das Vacas | `Anotações linha 5` |
| `10.240.240.10`, `172.16.10.2`, `45.184.113.1`, `45.184.114.193` | 45.184.113.1 / 45.184.114.193 / NAT / http://10.240.240.10/ / 172.16.10.2 / OLT Vsol Epon - Aliança | `Anotações linha 6` |
| `172.16.11.2`, `45.184.113.2`, `45.184.114.194` | 45.184.113.2 / 45.184.114.194 / NAT / [credencial removida] / 172.16.11.2 / OLT Vsol Epon - C. de Maria | `Anotações linha 7` |
| `172.16.12.2`, `45.184.113.3`, `45.184.114.195` | 45.184.113.3 / Switch Mikrotik CRS - Loopback / 45.184.114.195 / NAT / [credencial removida] / 172.16.12.2 / OLT Vsol Gpon - São Roque | `Anotações linha 8` |
| `172.16.13.2`, `45.184.113.4`, `45.184.114.196` | 45.184.113.4 / SGP Gateway / 45.184.114.196 / NAT / 172.16.13.2 / OLT Vsol Gpon - Umburanas - Malhador . R. do Peixe | `Anotações linha 9` |
| `172.16.14.2`, `45.184.113.5`, `45.184.114.197` | 45.184.113.5 / SGP IP de Acesso / 45.184.114.197 / NAT / Proxmox 1 / 172.16.14.2 / OLT Cianet Epon - Trapiá - Passaginha | `Anotações linha 10` |
| `172.15.254.2`, `172.16.15.2`, `45.184.113.6`, `45.184.114.198` | 45.184.113.6 / Mais Saude VPN - Fabinha / 45.184.114.198 / NAT / 172.15.254.2 / 172.16.15.2 / OLT Vsol Gpon - Alto Bonito - Cachoeirinha | `Anotações linha 11` |
| `172.16.20.2`, `45.184.113.7`, `45.184.114.199` | 45.184.113.7 / caixaeconomicafederal / 45.184.114.199 / NAT / [credencial removida] / 172.16.20.2 / OLT Vsol Epon - Tamandua | `Anotações linha 12` |
| `172.16.30.2`, `45.184.113.8`, `45.184.114.200` | 45.184.113.8 / Balanceador de Canais - Will / 45.184.114.200 / NAT / [credencial removida] / 172.16.30.2 / OLT Cianet Epon - Trapiá - Passaginha | `Anotações linha 13` |
| `10.255.255.10`, `45.184.113.9`, `45.184.114.201` | 45.184.113.9 / Balanceador de Canais - Will / 45.184.114.201 / NAT / 10.255.255.10 / OLT Vsol Epon - Caiçara | `Anotações linha 14` |
| `100.117.117.2`, `45.184.113.10`, `45.184.114.202` | 45.184.113.10 / coubali 2 / 45.184.114.202 / NAT / Proxmox 2 / 100.117.117.2 / CISCO ASR 1002-X | `Anotações linha 15` |
| `172.16.254.2`, `192.168.200.250`, `45.184.113.11`, `45.184.114.203` | 45.184.113.11 / plasma / 45.184.114.203 / NAT / 172.16.254.2 / 192.168.200.250 / OLT Fiberhome | `Anotações linha 16` |
| `172.17.241.2`, `45.184.113.12`, `45.184.114.204` | 45.184.113.12 / planetbolsas / 45.184.114.204 / NAT / [credencial removida] / 172.17.241.2 / CRS 317 - switch | `Anotações linha 17` |
| `172.17.242.2`, `45.184.113.13`, `45.184.114.205` | 45.184.113.13 / classecouro / 45.184.114.205 / NAT / [credencial removida] / 172.17.242.2 / CCR 2116 | `Anotações linha 18` |
| `172.17.253.2`, `45.184.113.14`, `45.184.114.206` | 45.184.113.14 / coubali / 45.184.114.206 / NAT / 172.17.253.2 / Switch Tp-Link | `Anotações linha 19` |
| `192.168.250.2`, `45.184.113.15`, `45.184.114.207` | 45.184.113.15 / matheus / 45.184.114.207 / NAT / OLT C. de Maria / 192.168.250.2 / OLT Hwauei | `Anotações linha 20` |
| `45.184.113.24`, `45.184.114.216` | 45.184.113.24 / arion service - Bradesco / 45.184.114.216 / NAT / OLT Aliança | `Anotações linha 29` |
| `10.230.230.5`, `45.184.113.25`, `45.184.114.217` | 45.184.113.25 / VPN Speed / 45.184.114.217 / NAT / https://10.230.230.5/action/login.html | `Anotações linha 30` |
| `45.184.113.29`, `45.184.114.221` | 45.184.113.29 / CDNTV / 45.184.114.221 / NAT / ISSABEL - | `Anotações linha 34` |
| `45.184.113.32`, `45.184.114.224` | 45.184.113.32 / DNS Recursivo / 45.184.114.224 / NAT / [credencial removida] | `Anotações linha 37` |
| `45.184.113.33`, `45.184.114.225` | 45.184.113.33 / DNS Recursivo / 45.184.114.225 / NAT | `Anotações linha 38` |
| `45.184.113.34`, `45.184.114.226` | 45.184.113.34 / Speedtest / 45.184.114.226 / NAT / GO-IP 1P ISSABEL - FIXO | `Anotações linha 39` |
| `45.184.113.36`, `45.184.114.228` | 45.184.113.36 / issabel / 45.184.114.228 / NAT / [credencial removida] | `Anotações linha 41` |
| `45.184.113.37`, `45.184.114.229` | 45.184.113.37 / issabel / 45.184.114.229 / NAT / [credencial removida] | `Anotações linha 42` |
| `45.184.113.38`, `45.184.114.230` | 45.184.113.38 / Gerencia Switch Tplink / 45.184.114.230 / NAT | `Anotações linha 43` |
| `45.184.113.39`, `45.184.114.231` | 45.184.113.39 / Gerencia Switch Tplink / 45.184.114.231 / NAT / GO-IP 4P ISSABEL - Celular | `Anotações linha 44` |
| `100.117.117.2`, `45.184.113.49`, `45.184.114.241` | 45.184.113.49 / Devolvido para Unir em troca de um /25 / 45.184.114.241 / NAT / IP do Cisco: 100.117.117.2 | `Anotações linha 54` |
| `45.184.113.53`, `45.184.114.245` | 45.184.113.53 / Devolvido para Unir em troca de um /25 / 45.184.114.245 / NAT / Windows Fiberhome | `Anotações linha 58` |
| `45.184.113.57`, `45.184.114.249` | 45.184.113.57 / Devolvido para Unir em troca de um /25 / 45.184.114.249 / NAT / Zabbix | `Anotações linha 62` |
| `45.184.113.61`, `45.184.114.253` | 45.184.113.61 / Devolvido para Unir em troca de um /25 / 45.184.114.253 / NAT / Windows OLT Cianet | `Anotações linha 66` |
| `191.227.132.1`, `191.227.133.1` | 191.227.132.1 / 191.227.133.1 / NAT / Switch Serra das Vacas | `Ips Speed linha 10` |
| `10.240.240.10`, `172.16.10.2`, `191.227.132.2`, `191.227.133.2` | 191.227.132.2 / 191.227.133.2 / NAT / http://10.240.240.10/ / 172.16.10.2 / OLT Vsol Epon - Aliança | `Ips Speed linha 11` |
| `172.16.11.2`, `191.227.132.3`, `191.227.133.3` | 191.227.132.3 / Speed Eventos - Access Point / 191.227.133.3 / NAT / [credencial removida] / 172.16.11.2 / OLT Vsol Epon - C. de Maria | `Ips Speed linha 12` |
| `172.16.12.2`, `191.227.132.4`, `191.227.133.4` | 191.227.132.4 / Zabbix / 191.227.133.4 / NAT / [credencial removida] / 172.16.12.2 / OLT Vsol Gpon - São Roque | `Ips Speed linha 13` |
| `172.16.13.2`, `191.227.132.5`, `191.227.133.5` | 191.227.132.5 / Zabbix / 191.227.133.5 / NAT / 172.16.13.2 / OLT Vsol Gpon - Umburanas - Malhador . R. do Peixe | `Ips Speed linha 14` |
| `172.16.14.2`, `191.227.132.6`, `191.227.133.6` | 191.227.132.6 / VPN Speed / 191.227.133.6 / NAT / Proxmox 1 / 172.16.14.2 / OLT Cianet Epon - Trapiá - Passaginha | `Ips Speed linha 15` |
| `172.15.254.2`, `172.16.15.2`, `191.227.132.7`, `191.227.133.7` | 191.227.132.7 / 191.227.133.7 / NAT / 172.15.254.2 / 172.16.15.2 / OLT Vsol Gpon - Alto Bonito - Cachoeirinha | `Ips Speed linha 16` |
| `172.16.20.2`, `191.227.132.8`, `191.227.133.8` | 191.227.132.8 / 191.227.133.8 / NAT / [credencial removida] / 172.16.20.2 / OLT Vsol Epon - Tamandua | `Ips Speed linha 17` |
| `10.255.255.10`, `191.227.132.9`, `191.227.133.9` | 191.227.132.9 / Switch Mikrotik CRS - Loopback / 191.227.133.9 / NAT / [credencial removida] / 10.255.255.10 / OLT Vsol Epon - Caiçara | `Ips Speed linha 18` |
| `100.117.117.2`, `191.227.132.10`, `191.227.133.10` | 191.227.132.10 / SGP - Gateway / 191.227.133.10 / NAT / 100.117.117.2 / CISCO ASR 1002-X | `Ips Speed linha 19` |
| `191.227.132.11`, `191.227.133.11`, `192.168.200.250` | 191.227.132.11 / SGP - IP / 191.227.133.11 / NAT / Proxmox 2 / 192.168.200.250 / OLT Fiberhome | `Ips Speed linha 20` |
| `172.16.254.2`, `172.17.241.2`, `191.227.132.12`, `191.227.133.12` | 191.227.132.12 / DNS Recursivo - Gateway / 191.227.133.12 / NAT / 172.16.254.2 / 172.17.241.2 / CRS 317 - switch | `Ips Speed linha 21` |
| `172.17.242.2`, `191.227.132.13`, `191.227.133.13` | 191.227.132.13 / DNS Recursivo - IP / 191.227.133.13 / NAT / [credencial removida] / 172.17.242.2 / CCR 2116 | `Ips Speed linha 22` |
| `172.17.253.2`, `191.227.132.14`, `191.227.133.14` | 191.227.132.14 / Speed Test - Gateway / 191.227.133.14 / NAT / [credencial removida] / 172.17.253.2 / Switch Tp-Link | `Ips Speed linha 23` |
| `191.227.132.15`, `191.227.133.15`, `192.168.250.2` | 191.227.132.15 / Speed Test - IP / 191.227.133.15 / NAT / 192.168.250.2 / OLT Hwauei | `Ips Speed linha 24` |
| `191.227.132.16`, `191.227.133.16` | 191.227.132.16 / Issabel / 191.227.133.16 / NAT / OLT C. de Maria | `Ips Speed linha 25` |
| `10.230.230.10`, `191.227.132.17`, `191.227.133.17` | 191.227.132.17 / Issabel / 191.227.133.17 / NAT / https://10.230.230.10/action/login.html | `Ips Speed linha 26` |
| `191.227.132.21`, `191.227.133.21` | 191.227.132.21 / Will / 191.227.133.21 / NAT / OLT Aliança | `Ips Speed linha 30` |
| `191.227.132.26`, `191.227.133.26` | 191.227.132.26 / 191.227.133.26 / NAT / ISSABEL - | `Ips Speed linha 35` |
| `191.227.132.36`, `191.227.133.36` | 191.227.132.36 / 191.227.133.36 / NAT / GO-IP 4P ISSABEL - Celular | `Ips Speed linha 45` |
| `100.117.117.2`, `191.227.132.10`, `191.227.132.46`, `191.227.133.46` | 191.227.132.46 / 191.227.133.46 / NAT / IP do Cisco: 100.117.117.2 OU  191.227.132.10 | `Ips Speed linha 55` |
| `191.227.132.50`, `191.227.133.50` | 191.227.132.50 / CDNTV / 191.227.133.50 / NAT / Windows Fiberhome | `Ips Speed linha 59` |
| `191.227.132.54`, `191.227.133.54` | 191.227.132.54 / Balanceador de Canais - Will / 191.227.133.54 / NAT / Zabbix | `Ips Speed linha 63` |
| `172.24.255.2`, `191.227.132.55`, `191.227.133.55` | 191.227.132.55 / Balanceador de Canais - Will / 191.227.133.55 / NAT / http://172.24.255.2/zabbix/index.php | `Ips Speed linha 64` |
| `191.227.132.59`, `191.227.133.59` | 191.227.132.59 / Speed - Escritorio / 191.227.133.59 / NAT / Acesso Zabbix SSH | `Ips Speed linha 68` |
| `191.227.132.72`, `191.227.133.72` | 191.227.132.72 / Mais Saude VPN - Fabinha / 191.227.133.72 / NAT / Acesso The Dude - Winbox | `Ips Speed linha 81` |
| `191.227.132.76`, `191.227.133.76` | 191.227.132.76 / Raikele - VPN / 191.227.133.76 / NAT | `Ips Speed linha 85` |
| `191.227.132.77`, `191.227.133.77` | 191.227.132.77 / Ferraco / 191.227.133.77 / NAT / Acesso Issabel - SSH | `Ips Speed linha 86` |
| `191.227.132.81`, `191.227.133.81` | 191.227.132.81 / 191.227.133.81 / NAT / Acesso Issabel - Web | `Ips Speed linha 90` |
| `191.227.132.86`, `191.227.133.86` | 191.227.132.86 / 191.227.133.86 / NAT / Acesso SGP - SSH | `Ips Speed linha 95` |
| `191.227.132.90`, `191.227.133.90` | 191.227.132.90 / 191.227.133.90 / NAT / Windows OLT Cianet | `Ips Speed linha 99` |
| `191.227.132.107`, `191.227.133.107` | 191.227.132.107 / 191.227.133.107 / NAT / SGP-root | `Ips Speed linha 116` |
| `191.227.132.111`, `191.227.133.111` | 191.227.132.111 / 191.227.133.111 / NAT / DNS-root | `Ips Speed linha 120` |
| `172.22.250.2` | Datacom - acesso gerenciado; usuario william; segredo id speed/datacom/172.22.250.2 | `manual` |
