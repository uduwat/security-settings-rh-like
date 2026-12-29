#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi

dnf install aide -y

if [[ ! -f /var/lib/aide/aide.db.gz ]]; then
    aide --init
    mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
fi

cp aide-check.service /etc/systemd/system/
cp aide-check.timer /etc/systemd/system/

systemctl daemon-reload
systemctl enable --now aide-check.timer

echo "End"