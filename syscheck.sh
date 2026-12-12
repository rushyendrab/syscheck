#!/usr/bin/env bash
echo "== Disk =="
df -h /
echo "== Memory =="
free -h
echo "== Uptime =="
uptime -p

usage=$(df --output=pcent / | tail -1 | tr -dc '0-9')
if [ "$usage" -ge "${1:-80}" ]; then
  echo "WARNING: disk is ${usage}% full"
else
  echo "Disk usage OK (${usage}%)"
fi
