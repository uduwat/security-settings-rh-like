#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
    echo "Run as root"
    exit 1
fi


cp 01-ssh-hardening.conf /etc/ssh/sshd_config.d/

systemctl restart sshd

echo "End"