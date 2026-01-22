# Lab 10.01 — Troubleshooting Method + Fast Triage Commands

## Goal
Build an exam-ready troubleshooting routine.

## The 60-second triage checklist
1. What changed?
2. Is the service running?
3. What do logs say?
4. DNS vs IP?
5. Disk full? CPU pegged? Memory?

## Step 1 — System snapshot
```bash
$ uptime
$ free -h
$ df -h
$ lsblk
```

## Step 2 — Service triage
Example: ssh
```bash
$ systemctl status ssh --no-pager
$ journalctl -u ssh -b --no-pager | tail -n 30
```

## Step 3 — Networking triage
```bash
$ ip a
$ ip r
$ getent hosts example.com
$ ping -c 2 1.1.1.1
```

## Step 4 — Use the helper script
Run:
```bash
$ sudo bash scripts/collect-triage.sh
```

It writes a timestamped file in `logs/`.

## Checkpoint
- You can collect evidence quickly.
