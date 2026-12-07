# Lab 01 — Baseline and system health

## Scenario
A service owner reports that a Linux host feels slow. You have no confirmed root cause.

## Goal
Collect a baseline without changing system state.

## Exercise
Run:
```bash
chmod +x scripts/*.sh
./scripts/collect-baseline.sh | tee baseline.txt
```

Then inspect:
```bash
uptime
vmstat 1 5
free -h
df -hP
df -iP
ps -eo state,pid,comm,wchan:32 --sort=state | head -n 25
```

## Questions
1. What are the 1-, 5-, and 15-minute load averages? How many vCPUs are available?
2. Is memory actually exhausted, or is Linux using memory for cache?
3. Is any filesystem or inode pool close to exhaustion?
4. Are there tasks in uninterruptible sleep (`D` state)?
5. What additional information would you request from the service owner?

## Deliverable
Save `baseline.txt`, write a short interpretation, and complete an incident report. Do not claim a root cause from baseline data alone.
