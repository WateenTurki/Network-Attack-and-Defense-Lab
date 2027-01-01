# Network Attack and Defense Lab

A team course project that reproduces internal network attacks in an isolated virtual lab, then hardens the target server and tests the defenses.

## Lab Setup

Three Ubuntu 22.04 virtual machines in VirtualBox on an internal network (`192.168.10.0/24`).

| Machine | Role | IP |
|---|---|---|
| A | Attacker | 192.168.10.10 |
| B | Client | 192.168.10.20 |
| C | Server (SSH, HTTP, FTP, Telnet) | 192.168.10.30 |

![Network topology](screenshots/topology.png)

## Attack Simulation

- **Reconnaissance:** TCP Connect and SYN scans with Nmap, with TCP flags analyzed in Wireshark from tcpdump captures
- **Interception:** Man-in-the-middle attack between the client and server using ARP spoofing (`arpspoof`)

![SYN scan before hardening](screenshots/scan-before.png)
![Intercepted traffic in Wireshark](screenshots/mitm-capture.png)

## Defense

The rules are in [`firewall-rules.sh`](firewall-rules.sh).

- SSH allowed only from the client machine
- FTP and Telnet blocked
- Other new TCP connections, including HTTP, logged and dropped
- Blocked and suspicious traffic monitored through kernel logs and tcpdump

After hardening, a SYN scan from the attacker showed all 1000 scanned ports as filtered.

![SYN scan after hardening](screenshots/scan-after.png)
![Detection log](screenshots/detection-log.png)

## Residual Risk

The firewall does not stop ARP spoofing. We added static ARP entries on the client and server, and proposed VLAN segmentation with Dynamic ARP Inspection.

## Limitations

- The ARP spoofing attack was not re-run after adding the static entries.
- Detection is log-based; every new TCP connection attempt is logged, with no scan threshold. This is not a full intrusion detection system.
- Firewall rules and static ARP entries were not configured to persist after reboot.

## Tools

VirtualBox, Ubuntu, Nmap, Wireshark, tcpdump, dsniff (arpspoof), iptables

*All testing was done in an isolated lab for educational purposes.*
