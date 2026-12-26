# Task 2: Network Security and Vulnerability Scan Report

## 1. Scope and Environment

- **Attacker Machine:** Kali Linux (Host-Only Lab Network)
- **Target Machine:** Metasploitable2 / Authorized Local Test Target
- **Note:** All active scans and simulations are strictly performed in an isolated lab environment.

## 2. Reconnaissance Summary

- **Passive Recon:** Whois, Nslookup, Google Dorking, Shodan (documented with sample/public read-only checks).
- **Active Recon:** Ping sweep to discover live hosts and Netcat/Nmap banner grabbing.

## 3. Nmap Scan Findings

- **TCP SYN Scan (`-sS`):** Add open ports found.
- **UDP Scan (`-sU`):** Add open UDP ports found.
- **Service Version & OS (`-sV -O`):** Add detected services and OS guess.

## 4. Vulnerability Scan Analysis (OpenVAS / Nessus)

| Severity | Count | Key Finding Example | Mitigation |
| --- | --- | --- | --- |
| Critical | 0 | Update after lab scan | Disable/patch vulnerable service |
| High | 0 | Update after lab scan | Restrict access / update version |
| Medium | 0 | Update after lab scan | Harden configuration |
| Low | 0 | Update after lab scan | Apply best-practice headers/banners |

## 5. Wireshark Packet Analysis

- **HTTP / DNS / FTP:** Captured and inspected clear-text traffic.
- **FTP Credential Filter:** `ftp.request.command == "USER" || ftp.request.command == "PASS"`
- **SYN Flood Analysis:** Observed repeated TCP SYN packets without completed 3-way handshakes (`tcp.flags.syn == 1 && tcp.flags.ack == 0`).

## 6. Firewall Rules (`iptables`)

- Applied allow/deny rules on target ports and verified blocked scan attempts.
  