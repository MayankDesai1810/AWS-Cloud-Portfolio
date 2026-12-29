#!/bin/bash

# ============================================================
# Security Appliance - Amazon Linux
# Allow SSH + HTTP, block everything else
# ============================================================

# Update system
yum update -y

# Install iptables
yum install -y iptables-services

# ============================================================
# Enable IPv4 forwarding
# ============================================================

cat > /etc/sysctl.d/99-router.conf <<EOF
net.ipv4.ip_forward = 1
EOF

sysctl --system

# ============================================================
# Flush existing rules
# ============================================================

iptables -F
iptables -X

# ============================================================
# Default policies - BLOCK
# ============================================================

iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT DROP

# ============================================================
# Allow localhost
# ============================================================

iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT

# ============================================================
# Allow established / related traffic
# ============================================================

iptables -A INPUT \
    -m conntrack \
    --ctstate ESTABLISHED,RELATED \
    -j ACCEPT

iptables -A FORWARD \
    -m conntrack \
    --ctstate ESTABLISHED,RELATED \
    -j ACCEPT

iptables -A OUTPUT \
    -m conntrack \
    --ctstate ESTABLISHED,RELATED \
    -j ACCEPT

# ============================================================
# ALLOW SSH - TCP 22
# ============================================================

# SSH to the security appliance
iptables -A INPUT \
    -p tcp \
    --dport 22 \
    -m conntrack \
    --ctstate NEW \
    -j ACCEPT

# SSH forwarded through the security appliance
iptables -A FORWARD \
    -p tcp \
    --dport 22 \
    -m conntrack \
    --ctstate NEW \
    -j ACCEPT

# ============================================================
# ALLOW HTTP - TCP 80
# ============================================================

# HTTP to the security appliance
iptables -A INPUT \
    -p tcp \
    --dport 80 \
    -m conntrack \
    --ctstate NEW \
    -j ACCEPT

# HTTP forwarded through the security appliance
iptables -A FORWARD \
    -p tcp \
    --dport 80 \
    -m conntrack \
    --ctstate NEW \
    -j ACCEPT

# ============================================================
# Save rules
# ============================================================

service iptables save

systemctl enable iptables
systemctl restart iptables

# ============================================================
# Show rules
# ============================================================

iptables -L -n -v