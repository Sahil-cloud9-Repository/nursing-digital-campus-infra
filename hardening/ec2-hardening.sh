#!/bin/bash

# Update system
yum update -y

# Disable root login
sed -i 's/PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config

# Install firewall
yum install -y firewalld
systemctl start firewalld
systemctl enable firewalld

# Disable unused services
systemctl disable telnet