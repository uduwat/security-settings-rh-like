#!/bin/env bash

if [[ "$EUID" -ne 0 ]]; then
  echo "Run as root"
  exit 1
fi

dnf install git -y
git clone https://github.com/uduwat/security-settings-rh-like.git
cd security-settings-rh-like
git pull


for DIR in */; do
    (
        cd "$DIR"
        bash install.sh
    )
done