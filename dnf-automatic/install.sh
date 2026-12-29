#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
  echo "Run as root"
  exit 1
fi

dnf install dnf-automatic -y

mv /etc/dnf/automatic.conf /etc/dnf/automatic.conf.def

cp automatic.conf /etc/dnf/automatic.conf

systemctl daemon-reload
systemctl enable --now dnf-automatic.timer


echo "End"