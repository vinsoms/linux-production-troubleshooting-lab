#!/usr/bin/env bash
set -u

echo "===== SYSTEM BASELINE ====="
echo "Timestamp: $(date -Is)"
echo
echo "===== HOST ====="
hostnamectl 2>/dev/null || hostname
echo
echo "===== UPTIME / LOAD ====="
uptime
echo
echo "===== CPU ====="
nproc
lscpu 2>/dev/null | sed -n '1,18p' || true
echo
echo "===== MEMORY ====="
free -h
echo
echo "===== FILESYSTEM CAPACITY ====="
df -hP
echo
echo "===== INODE CAPACITY ====="
df -iP
echo
echo "===== VMSTAT (5 samples) ====="
vmstat 1 5
echo
echo "===== NETWORK INTERFACES ====="
ip -br addr 2>/dev/null || true
echo
echo "===== ROUTING ====="
ip route 2>/dev/null || true
echo
echo "===== TOP PROCESSES BY CPU ====="
ps -eo pid,ppid,stat,%cpu,%mem,comm --sort=-%cpu | head -n 12
echo
echo "===== TOP PROCESSES BY MEMORY ====="
ps -eo pid,ppid,stat,%cpu,%mem,comm --sort=-%mem | head -n 12
echo "===== END BASELINE ====="
