#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi


cp issue issue.net /usr/lib/
chmod 644 /usr/lib/issue /usr/lib/issue.net
ln -sfn ../usr/lib/issue /etc/issue
ln -sfn ../usr/lib/issue.net /etc/issue.net
restorecon -v /usr/lib/issue /usr/lib/issue.net /etc/issue /etc/issue.net
systemctl restart sshd


echo "Linux hardening..."

# SYSCTL
echo "Configuring sysctl..."

cp 01-sysctl-hardening.conf \
   /etc/sysctl.d/99-hardening.conf

sysctl --system


# COREDUMP
echo "Configuring coredump..."

mkdir -p /etc/systemd/coredump.conf.d/

cp 01-coredump-hardening.conf \
   /etc/systemd/coredump.conf.d/99-hardening.conf


# FIREWIRE
echo "Disabling FireWire..."

cp 01-firewire-hardening.conf \
   /etc/modprobe.d/99-hardening.conf

# FIREWIRE
echo "Adding audit rules..."

cp 99-audit-rules.conf \
   /etc/audit/rules.d/99-audit-rules.conf 

echo "End"