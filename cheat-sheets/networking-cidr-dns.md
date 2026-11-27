# Networking: subnet masks, CIDR, DNS

| CIDR | Mask | Usable hosts |
|---|---|---|
| /30 | 255.255.255.252 | 2 |
| /29 | 255.255.255.248 | 6 |
| /28 | 255.255.255.240 | 14 |
| /27 | 255.255.255.224 | 30 |
| /26 | 255.255.255.192 | 62 |
| /25 | 255.255.255.128 | 126 |
| /24 | 255.255.255.0 | 254 |
| /23 | 255.255.254.0 | 510 |
| /22 | 255.255.252.0 | 1022 |
| /16 | 255.255.0.0 | 65534 |

Usable hosts = 2^(32 - prefix) - 2. Private ranges: 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16. A 169.254.x.x address (APIPA) means the client got no DHCP answer.

```bash
ip a; ip r; ss -tulpn
ping -c 3 8.8.8.8 ; dig +short A example.com
dig @10.0.0.10 _ldap._tcp.dc._msdcs.corp.local SRV
tracepath example.com ; curl -I https://example.com
```

```powershell
ipconfig /all ; Get-NetIPConfiguration
Resolve-DnsName example.com -Server 8.8.8.8
Test-NetConnection server01 -Port 445
nltest /dsgetdc:corp.local
```
