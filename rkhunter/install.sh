#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi

dnf install epel-release -y
dnf install rkhunter -y

rkhunter --update

if [[ ! -f /var/lib/rkhunter/db/rkhunter.dat ]]; then
    rkhunter --propupd
fi

cp rkhunter-check.service /etc/systemd/system/
cp rkhunter-check.timer /etc/systemd/system/

systemctl daemon-reload
systemctl enable --now rkhunter-check.timer

echo "End"