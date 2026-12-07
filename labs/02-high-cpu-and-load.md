# Lab 02 — High CPU and high load

## Safety
Run only in your disposable VM. Keep the test short and stop it if the VM becomes unresponsive.

## Part A: Observe normal state
```bash
uptime
mpstat -P ALL 1 5
top
ps -eo pid,ppid,stat,%cpu,%mem,comm --sort=-%cpu | head
```

## Part B: Generate a controlled CPU workload
If `stress-ng` is installed:
```bash
stress-ng --cpu 1 --timeout 45s --metrics-brief
```
In another terminal:
```bash
mpstat -P ALL 1
vmstat 1
top
```

Stop the workload by waiting for its timeout or pressing Ctrl+C in its terminal.

## Investigation prompts
- Is CPU usage high across all cores or isolated to one core?
- Is the process CPU-bound or waiting on I/O?
- Does load average rise in proportion to CPU demand?
- What do `r`, `b`, `us`, `sy`, `wa`, and `st` in `vmstat` indicate?
- How would you distinguish CPU saturation from high load caused by blocked I/O?

## Part C: High load with low CPU (analysis only)
Inspect:
```bash
vmstat 1 10
iostat -xz 1 5
ps -eo state,pid,comm,wchan:32 | awk '$1 ~ /D/ {print}'
```
Look for blocked tasks and storage latency. Do not kill processes merely because they are in `D` state; identify the underlying I/O or kernel wait.

## Deliverable
Record before/during/after observations and explain the evidence for CPU saturation versus I/O wait.
