#!/usr/bin/env bash

if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
  echo "Usage: bash syscheck.sh [limit]   (disk warning %, default 80)"
  exit 0
fi
if ! [[ "${1:-80}" =~ ^[0-9]+$ ]]; then
  echo "Error: limit must be a number" >&2
  exit 1
fi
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

echo "== Top memory processes =="
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo "== CPU load (1, 5, 15 min) =="
cut -d ' ' -f 1-3 /proc/loadavg
