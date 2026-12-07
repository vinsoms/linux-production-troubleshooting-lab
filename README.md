# Linux Production Troubleshooting Lab

A hands-on, safety-first lab for practising Linux incident investigation. The goal is to build a repeatable troubleshooting method: establish impact, collect evidence, isolate the layer, mitigate safely, and verify recovery.

> **Safety:** Run these exercises only in a disposable Linux VM that you own or are authorised to administer. Do not run stress, network impairment, filesystem simulation, or cleanup commands on production systems. Read each lab before executing commands.

## Learning objectives

- Establish a baseline before changing anything.
- Diagnose CPU pressure, memory pressure, disk capacity/inode pressure, and network latency.
- Distinguish symptoms from root causes.
- Prefer evidence-led, low-risk mitigation over restarting services or increasing limits blindly.
- Record findings in a concise incident report.

## Lab environment

Recommended:
- Ubuntu Server 22.04/24.04 or Oracle Linux 8/9 VM
- 2 vCPU and 2–4 GB RAM (smaller VMs are also useful for memory exercises)
- 20 GB free disk space
- sudo access
- Snapshot before starting

Install common tools (Ubuntu/Debian):
```bash
sudo apt update
sudo apt install -y sysstat procps iproute2 iputils-ping mtr-tiny stress-ng fio
```

For Oracle Linux/RHEL, use the appropriate enabled repositories and package manager. Package names may vary.

## Repository map

```text
.
├── README.md
├── docs/
│   ├── troubleshooting-method.md
│   └── incident-report-template.md
├── labs/
│   ├── 01-baseline-and-system-health.md
│   ├── 02-high-cpu-and-load.md
│   ├── 03-memory-pressure-and-oom.md
│   ├── 04-disk-space-and-inodes.md
│   └── 05-network-latency-and-packet-loss.md
└── scripts/
    ├── collect-baseline.sh
    └── collect-diagnostics.sh
```

## Suggested sequence

1. Read `docs/troubleshooting-method.md`.
2. Run `scripts/collect-baseline.sh` and save the output.
3. Complete Labs 01–05 in order.
4. For every exercise, complete `docs/incident-report-template.md`.
5. Add your own screenshots, command outputs (sanitised), and lessons learned.

## Evidence to publish

For each lab, publish:
- Problem statement and impact
- Environment details
- Investigation commands and selected output
- Hypotheses considered
- Root cause
- Mitigation and validation
- Preventive actions

Never publish credentials, public IPs, hostnames tied to an employer, customer data, internal logs, or proprietary diagrams.

## Project status

Starter repository. Add your own lab evidence as you complete each exercise.
