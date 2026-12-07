#!/usr/bin/env bash
set -u

OUT="${1:-diagnostics-$(date +%Y%m%d-%H%M%S).txt}"
{
  echo "===== DIAGNOSTICS $(date -Is) ====="
  echo "--- uptime"; uptime
  echo "--- memory"; free -h
  echo "--- vmstat"; vmstat 1 5
  echo "--- filesystems"; df -hP
  echo "--- inodes"; df -iP
  echo "--- disk devices"; lsblk 2>/dev/null || true
  echo "--- top CPU"; ps -eo pid,ppid,stat,%cpu,%mem,comm --sort=-%cpu | head -n 20
  echo "--- top memory"; ps -eo pid,ppid,stat,%cpu,%mem,comm --sort=-%mem | head -n 20
  echo "--- sockets summary"; ss -s 2>/dev/null || true
  echo "--- interface counters"; ip -s link 2>/dev/null || true
  echo "--- recent kernel messages (may require sudo)"
  dmesg --ctime 2>/dev/null | tail -n 60 || true
} > "$OUT"
echo "Wrote diagnostics to: $OUT"
echo "Review and redact hostnames, IP addresses, usernames, and other sensitive details before sharing."
