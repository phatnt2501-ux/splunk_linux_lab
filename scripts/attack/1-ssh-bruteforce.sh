#!/usr/bin/env bash
# Run on Kali. LAB ONLY: the target is fixed to the lab VM.
TARGET=192.168.56.10

read -rsp "labuser lab password (added last, to simulate a successful guess): " PW; echo
list=$(mktemp)
for i in $(seq 1 15); do echo "wrong-$i"; done > "$list"
echo "$PW" >> "$list"
hydra -I -t 1 -l labuser -P "$list" ssh://$TARGET
rm -f "$list"
