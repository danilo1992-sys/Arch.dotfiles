#!/bin/bash

if ip link show tun0 &>/dev/null; then
  IP=$(ip -4 addr show tun0 | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
  echo "󰈀   ${IP}"
else
  echo "󰈀   Disconect"
fi
