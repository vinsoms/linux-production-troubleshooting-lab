# Lab 04 — Disk capacity and inode exhaustion

## Safety
Do not fill a real filesystem. This lab uses a small temporary directory and a capped number of small files. Check available space first.

## Part A: Identify the affected mount
```bash
df -hP
df -iP
findmnt
```

## Part B: Find large directories (same filesystem only)
Replace `/var` with the affected path:
```bash
sudo du -xhd1 /var 2>/dev/null | sort -h
```
Check for deleted files still held open:
```bash
sudo lsof +L1 2>/dev/null | head -n 30
```

## Part C: Safe small-file exercise
This creates at most 500 empty files under your own temporary directory, not in a system directory:
```bash
LABDIR="$(mktemp -d "$HOME/inode-lab.XXXXXX")"
echo "Lab directory: $LABDIR"
for i in $(seq 1 500); do : > "$LABDIR/file-$i"; done
df -iP "$HOME"
find "$LABDIR" -maxdepth 1 -type f | wc -l
```
Observe inode usage. Clean up only the exact directory printed by the command:
```bash
rm -r -- "$LABDIR"
```

## Investigation prompts
- What is the difference between byte capacity and inode capacity?
- Can a filesystem have free GBs but still fail file creation?
- Which directories commonly contain large files or many small files?
- Why should you identify file ownership and retention policy before deleting data?

## Deliverable
Document the filesystem, capacity/inode usage, evidence, and safe cleanup/retention recommendation.
