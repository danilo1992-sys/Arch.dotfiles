#!/bin/bash

if ip link show enp0s3 &>/dev/null; then
  IP=$(ip -4 addr show enp0s3 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
  echo "󰈀   ${IP}"
else
  echo "󰈀   Disconect"
fi
