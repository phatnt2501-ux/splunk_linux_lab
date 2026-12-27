#!/usr/bin/env bash
# Run on Kali. LAB ONLY: the target is fixed to the lab VM.
TARGET=192.168.56.10

for i in $(seq 1 60); do curl -s -o /dev/null "http://$TARGET/hidden-$i"; done
echo "sent 60 requests"
