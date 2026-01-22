# Lab 07.01 — SSH Keys, sudo hygiene, and basic hardening

## Goal
Use SSH keys, reduce password auth exposure, and practice sudo safely.

## Step 1 — Create an SSH keypair (inside your VM)
```bash
$ ssh-keygen -t ed25519 -f ~/.ssh/lab_ed25519 -N ""
$ ls -l ~/.ssh/lab_ed25519*
```

### Expected output (example)
```text
-rw------- 1 student student ... lab_ed25519
-rw-r--r-- 1 student student ... lab_ed25519.pub
```

## Step 2 — Authorize the key for your user
```bash
$ cat ~/.ssh/lab_ed25519.pub >> ~/.ssh/authorized_keys
$ chmod 600 ~/.ssh/authorized_keys
$ ls -l ~/.ssh/authorized_keys
```

## Step 3 — Verify sshd config (read-only first)
```bash
$ sudo sshd -T | head -n 30
$ sudo grep -E '^(PasswordAuthentication|PermitRootLogin)' /etc/ssh/sshd_config || true
```

## Step 4 — Disable root login (common best practice)
Edit safely:
```bash
$ sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.bak
$ sudo sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
$ sudo systemctl restart ssh
$ systemctl is-active ssh
```

### Expected output
```text
active
```

## Step 5 — sudo best practices
List allowed commands:
```bash
$ sudo -l
```

Avoid using root shells during normal admin work; prefer least-privilege.

## Checkpoint
- You can generate keys and use `authorized_keys`.
- You can safely edit sshd config with backups.
