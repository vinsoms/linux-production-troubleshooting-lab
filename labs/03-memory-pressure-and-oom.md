# Lab 03 — Memory pressure and OOM investigation

## Safety
Use a disposable VM with a snapshot. Memory stress can make a small VM unresponsive. Do not run this on a production host.

## Part A: Baseline
```bash
free -h
vmstat 1 5
ps -eo pid,ppid,%mem,rss,comm --sort=-rss | head -n 15
```

## Part B: Controlled memory pressure
If `stress-ng` is installed, use a small workload and short timeout. Start conservatively:
```bash
stress-ng --vm 1 --vm-bytes 20% --timeout 30s --metrics-brief
```
Observe in another terminal:
```bash
watch -n 1 free -h
vmstat 1
```
If the VM is very small, reduce the percentage or skip this part.

## Part C: Investigate OOM evidence
After the test, inspect:
```bash
dmesg --ctime 2>/dev/null | grep -i -E 'out of memory|oom|killed process' | tail -n 30
journalctl -k --since "15 minutes ago" 2>/dev/null | grep -i -E 'oom|killed process'
```

## Investigation prompts
- What is the difference between `free` and `available` memory?
- Did swap activity increase?
- Was a process killed, or did the stress workload simply exit at its timeout?
- What evidence distinguishes a Linux host OOM event from a container/cgroup OOM event?
- Why should you identify the memory consumer and leak pattern before increasing limits?

## Deliverable
Capture memory before/during/after and state whether an OOM kill actually occurred. Never infer OOM solely from a process exit code.
