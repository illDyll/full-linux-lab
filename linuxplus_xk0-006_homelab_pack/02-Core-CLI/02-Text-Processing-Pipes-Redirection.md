# Lab 02.02 — Redirection, Pipes, grep, sed, awk (Practical)

## Goal
Master the tools Linux+ loves: pipelines and text parsing.

## Step 1 — Create a sample log file
```bash
$ mkdir -p ~/lab02
$ cd ~/lab02
$ cat > sample.log <<'LOG'
INFO user=alice action=login ip=10.0.0.10
INFO user=bob action=login ip=10.0.0.11
WARN user=alice action=failed_login ip=10.0.0.10
INFO user=carol action=login ip=10.0.0.12
ERROR user=bob action=locked ip=10.0.0.11
LOG
$ wc -l sample.log
```

### Expected output
```text
5 sample.log
```

## Step 2 — Redirection basics
```bash
$ echo "hello" > out.txt
$ echo "world" >> out.txt
$ cat out.txt
```

### Expected output
```text
hello
world
```

## Step 3 — Pipes + grep
```bash
$ cat sample.log | grep WARN
$ grep -n "user=bob" sample.log
```

### Expected output (example)
```text
WARN user=alice action=failed_login ip=10.0.0.10
2:INFO user=bob action=login ip=10.0.0.11
5:ERROR user=bob action=locked ip=10.0.0.11
```

## Step 4 — sed replace
```bash
$ sed 's/login/LOGIN/g' sample.log | head
```

### What it means
- Replaces the text `login` with `LOGIN` on the fly (does not modify file unless you use `-i`).

## Step 5 — awk fields
Extract usernames:
```bash
$ awk '{print $2}' sample.log
```

### Expected output
```text
user=alice
user=bob
user=alice
user=carol
user=bob
```

Extract just the name (split on `=`):
```bash
$ awk -F'[= ]' '{print $3}' sample.log
```

### Expected output
```text
alice
bob
alice
carol
bob
```

## Step 6 — stderr vs stdout
```bash
$ ls /doesnotexist 1>ok.txt 2>err.txt || true
$ cat err.txt
```

### Expected output (example)
```text
ls: cannot access '/doesnotexist': No such file or directory
```

## Checkpoint
- You can use pipes, redirect output, and parse text with `grep/sed/awk`.

## Mini-challenge
1. Count how many lines contain `INFO`.
2. Print only the IP addresses.
