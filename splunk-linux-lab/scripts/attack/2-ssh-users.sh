#!/usr/bin/env bash
# Run on Kali. LAB ONLY: the target is fixed to the lab VM.
TARGET=192.168.56.10

list=$(mktemp)
printf '%s\n' admin test oracle backup guest deploy ftpuser postgres > "$list"
hydra -I -t 1 -L "$list" -p wrong-password ssh://$TARGET
rm -f "$list"
