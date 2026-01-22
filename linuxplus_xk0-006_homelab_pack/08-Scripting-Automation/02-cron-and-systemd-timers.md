# Lab 08.02 — Scheduling: cron and systemd timers

## Goal
Schedule jobs (common Linux+ task).

## Step 1 — cron (user)
Edit your crontab:
```bash
$ crontab -e
```

Add this line (runs every minute):
```text
* * * * * echo "cron ran at $(date -Is)" >> $HOME/cron.log
```

Wait ~2 minutes then:
```bash
$ tail -n 5 ~/cron.log
```

### Expected output (example)
```text
cron ran at 2026-01-19T22:40:00-05:00
cron ran at 2026-01-19T22:41:00-05:00
```

## Step 2 — systemd timer (more modern)
Create service:
```bash
$ sudo tee /etc/systemd/system/lab-timer.service >/dev/null <<'UNIT'
[Unit]
Description=Lab timer job

[Service]
Type=oneshot
ExecStart=/usr/bin/bash -c 'echo "timer ran at $(date -Is)" >> /var/log/lab-timer.log'
UNIT
```

Create timer:
```bash
$ sudo tee /etc/systemd/system/lab-timer.timer >/dev/null <<'UNIT'
[Unit]
Description=Run lab timer every 2 minutes

[Timer]
OnBootSec=1min
OnUnitActiveSec=2min

[Install]
WantedBy=timers.target
UNIT

$ sudo systemctl daemon-reload
$ sudo systemctl enable --now lab-timer.timer
$ systemctl list-timers --all | grep lab-timer
```

### Expected output
You should see `lab-timer.timer` scheduled.

Inspect log:
```bash
$ sudo tail -n 5 /var/log/lab-timer.log
```

## Checkpoint
- You can schedule cron and systemd timers.
