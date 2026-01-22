# Lab 07.02 — Firewall + service exposure (UFW)

## Goal
Understand how services become reachable, and how to control them.

## Step 1 — Install nginx (a simple web service)
```bash
$ sudo apt -y install nginx
$ systemctl is-active nginx
$ ss -tulpen | grep -E ':80\b' || true
```

### Expected output
`nginx` should be `active` and `ss` shows port 80 listening.

## Step 2 — UFW basics
```bash
$ sudo ufw status verbose
$ sudo ufw enable
$ sudo ufw status verbose
```

## Step 3 — Allow SSH, deny HTTP, verify
```bash
$ sudo ufw allow OpenSSH
$ sudo ufw deny 80/tcp
$ sudo ufw status numbered
```

## Step 4 — Re-allow HTTP
```bash
$ sudo ufw delete deny 80/tcp
$ sudo ufw allow 80/tcp
$ sudo ufw status numbered
```

## Checkpoint
- You can find listening ports.
- You can allow/deny with UFW.
