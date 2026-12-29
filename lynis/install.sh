#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi

dnf install epel-release -y
dnf install lynis -y

cp lynis-check.service /etc/systemd/system/
cp lynis-check.timer /etc/systemd/system/

systemctl daemon-reload
systemctl enable --now lynis-check.timer

echo "End"