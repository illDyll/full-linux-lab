# Lab 08.01 — Bash Scripting Basics (Linux+ Style)

## Goal
Write scripts that use variables, tests, loops, functions, and exit codes.

## Step 1 — Create a script skeleton
```bash
$ mkdir -p ~/lab08
$ cd ~/lab08
$ nano healthcheck.sh
```

Paste:
```bash
#!/usr/bin/env bash
set -euo pipefail

echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo "Disk:"
df -h / | tail -n 1

if systemctl is-active --quiet ssh; then
  echo "SSH: active"
else
  echo "SSH: inactive"
  exit 2
fi
```

Make executable and run:
```bash
$ chmod +x healthcheck.sh
$ ./healthcheck.sh
$ echo $?
```

### Expected output (example)
```text
Hostname: ubuntu-lab
Uptime: up 1 hour, 3 minutes
Disk:
/dev/sda2        49G  6.0G   41G  13% /
SSH: active
0
```

## Step 2 — Positional args
Create `greet.sh`:
```bash
$ cat > greet.sh <<'SH'
#!/usr/bin/env bash
name="${1:-friend}"
echo "Hello, $name"
SH
$ chmod +x greet.sh
$ ./greet.sh
$ ./greet.sh Dylon
```

### Expected output
```text
Hello, friend
Hello, Dylon
```

## Checkpoint
- You can write executable scripts.
- You understand exit codes and args.
