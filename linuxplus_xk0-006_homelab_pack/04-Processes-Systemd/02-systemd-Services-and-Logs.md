# Lab 04.02 — systemd Units and Journald Logs

## Goal
Manage services and read logs like a sysadmin.

## Step 1 — Inspect system state
```bash
$ systemctl status --no-pager
$ systemctl list-units --type=service --state=running | head
```

## Step 2 — Pick a service to inspect (ssh)
```bash
$ systemctl status ssh --no-pager
```

### Expected output (example snippet)
```text
Loaded: loaded (/lib/systemd/system/ssh.service; enabled; vendor preset: enabled)
Active: active (running)
```

## Step 3 — Enable/disable and start/stop (safe)
```bash
$ sudo systemctl stop ssh
$ systemctl is-active ssh || true
$ sudo systemctl start ssh
$ systemctl is-active ssh
```

### Expected output
```text
inactive
active
```

## Step 4 — View logs with journalctl
```bash
$ journalctl -u ssh --no-pager | tail -n 20
$ journalctl -b --no-pager | tail -n 20
```

## Step 5 — Create a custom service (hello service)
Create script:
```bash
$ sudo tee /usr/local/bin/hello-service.sh >/dev/null <<'SH'
#!/usr/bin/env bash
logger -t hello-service "Hello from systemd at $(date -Is)"
SH
$ sudo chmod +x /usr/local/bin/hello-service.sh
```

Create unit:
```bash
$ sudo tee /etc/systemd/system/hello.service >/dev/null <<'UNIT'
[Unit]
Description=Hello logging service

[Service]
Type=oneshot
ExecStart=/usr/local/bin/hello-service.sh

[Install]
WantedBy=multi-user.target
UNIT

$ sudo systemctl daemon-reload
$ sudo systemctl start hello.service
$ sudo systemctl status hello.service --no-pager
$ journalctl -t hello-service --no-pager | tail -n 5
```

### Expected output (example)
`status` should show `Active: inactive (dead)` because it is oneshot, but it ran successfully.

## Checkpoint
- You can read journal logs for a unit.
- You can create and run a simple unit.
