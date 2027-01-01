#!/bin/bash
# iptables rules applied on Machine C (server) in an isolated lab.
# Rule order matters. Not intended for production or remote servers.

# Allow established connections and loopback
sudo iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
sudo iptables -A INPUT -i lo -j ACCEPT

# SSH: allow only the client (192.168.10.20); log and reject others
sudo iptables -A INPUT -p tcp --dport 22 ! -s 192.168.10.20 -j LOG --log-prefix "SSH_BLOCKED: " --log-level 4
sudo iptables -A INPUT -p tcp --dport 22 -s 192.168.10.20 -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 22 -j REJECT

# Block FTP and Telnet
sudo iptables -A INPUT -p tcp -m multiport --dports 21,23 -j LOG --log-prefix "SERVICE_BLOCKED: " --log-level 4
sudo iptables -A INPUT -p tcp -m multiport --dports 21,23 -j REJECT

# Log and drop all other new TCP connection attempts
sudo iptables -A INPUT -p tcp --syn -j LOG --log-prefix "SYN_BLOCKED: " --log-level 4
sudo iptables -A INPUT -p tcp --syn -j DROP

# Detection logging, inserted at the top of the chain
sudo iptables -I INPUT -p tcp --dport 22 ! -s 192.168.10.20 -j LOG --log-prefix "SSH_RECON_DETECTED: " --log-level 4
sudo iptables -I INPUT -p tcp --syn -j LOG --log-prefix "SYN_SCAN_DETECTED: " --log-level 4
