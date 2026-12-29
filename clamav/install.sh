#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi

dnf install epel-release -y
dnf install clamav clamav-freshclam -y

systemctl enable --now clamav-freshclam.service

cp clamav-check.service /etc/systemd/system/
cp clamav-check.timer /etc/systemd/system/

systemctl daemon-reload
systemctl enable --now clamav-check.timer

echo "End"