# Task 2 Commands Cheat Sheet

## Reconnaissance

- `whois <domain>`
- `nslookup <domain>`
- `nmap -sn <subnet>/24` (ping sweep)
- `nc -nv <target_ip> <port>` (banner grabbing)

## Nmap Scanning

- `sudo nmap -sS <target_ip>` (TCP SYN scan)
- `sudo nmap -sU --top-ports 20 <target_ip>` (UDP scan)
- `sudo nmap -sV -O <target_ip> -oN reports/nmap-scan.txt` (Version + OS + save report)

## Wireshark Filters

- `http`
- `dns`
- `ftp.request.command == "USER" || ftp.request.command == "PASS"`
- `tcp.flags.syn == 1 && tcp.flags.ack == 0`

## Firewall (`iptables`)

- `sudo iptables -L -v -n` (list rules)
- `sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT` (allow SSH)
- `sudo iptables -A INPUT -p tcp --dport 23 -j DROP` (block Telnet)
- `sudo iptables -A INPUT -m state --state INVALID -j DROP`
  