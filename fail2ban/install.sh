#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi

dnf install epel-release -y
dnf install fail2ban -y

cp sshd.local /etc/fail2ban/jail.d/sshd.local
cp 00-firewalld.conf /etc/fail2ban/jail.d/00-firewalld.conf

systemctl enable --now fail2ban
systemctl restart fail2ban

echo "End"