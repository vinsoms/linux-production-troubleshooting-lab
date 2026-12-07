# A production-style Linux troubleshooting method

Use this sequence during an incident. Avoid jumping straight to a restart or configuration change.

## 1. Establish impact and scope

- What is failing: one process, one host, one service, or multiple hosts?
- When did it begin? Is it continuous or intermittent?
- Which users or transactions are affected?
- Is there a recent deployment, patch, configuration change, or traffic increase?
- Is there a safe workaround?

## 2. Establish a baseline

Capture time, uptime, load, CPU, memory, filesystems, processes, and network state before changing anything.

```bash
date -Is
hostname
uptime
nproc
free -h
df -hP
df -iP
vmstat 1 5
ip -br addr
ip route
```

## 3. Identify the constrained resource

| Symptom | First checks | What to look for |
|---|---|---|
| High CPU | `top`, `mpstat -P ALL 1`, `ps` | Sustained user/system CPU, one hot process, run queue |
| High load, low CPU | `vmstat 1`, `iostat -xz 1`, `ps` | I/O wait, blocked tasks, storage latency |
| Memory pressure | `free -h`, `vmstat 1`, `ps` | Available memory, swap activity, reclaim, OOM events |
| Disk full | `df -hP`, `du -xhd1` | Full filesystem, large directories, deleted-open files |
| Inodes full | `df -iP`, directory file counts | Many small files, inode exhaustion |
| Network latency | `ping`, `mtr`, `ss -s`, `ip -s link` | Loss, retransmits, interface errors, route changes |

## 4. Form and test hypotheses

Write down what the evidence supports and what it does not support. Change one variable at a time where possible. Prefer read-only diagnostics first.

## 5. Mitigate safely

- Follow the service owner's runbook and change controls.
- Prefer targeted mitigation over restarting an entire host.
- Preserve logs and evidence before cleanup.
- Understand rollback steps before changing configuration.
- Escalate when the fault crosses team or service boundaries.

## 6. Verify recovery

Compare the same signals captured during baseline: latency, error rate, saturation, process state, filesystem capacity, and user impact. Confirm the system remains stable after the immediate recovery.

## 7. Learn and prevent recurrence

Document root cause, contributing factors, detection gaps, and tracked follow-up actions. Keep the review blameless and focused on system improvements.
