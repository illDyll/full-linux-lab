# Lab 06.01 — IP, DNS, Routes, and Core Troubleshooting Tools

## Goal
Become fluent in networking commands commonly tested on Linux+.

## Step 1 — Identify interfaces and IPs
```bash
$ ip a
$ ip r
```

### Expected output
You should see:
- an interface like `enp0s1` or `ens33`
- a default route like `default via ...`

## Step 2 — DNS configuration
Ubuntu uses `systemd-resolved` on many installs:
```bash
$ resolvectl status 2>/dev/null | head -n 40 || true
$ cat /etc/resolv.conf
```

### What it means
- `resolvectl` shows active DNS servers and search domains

## Step 3 — Name resolution test
```bash
$ getent hosts example.com
$ ping -c 2 example.com
```

### Expected output (example)
`getent` returns one or more IPs.

## Step 4 — Trace paths and ports
```bash
$ traceroute -n 1.1.1.1 2>/dev/null || sudo apt -y install traceroute && traceroute -n 1.1.1.1
$ ss -tulpen | head
```

### What it means
- `ss` replaces older `netstat`

## Step 5 — Test HTTP connectivity
```bash
$ curl -I https://example.com | head
```

### Expected output (example)
```text
HTTP/2 200
...
```

## Step 6 — Firewall quick view (ufw)
```bash
$ sudo ufw status verbose
```

## Checkpoint
- You can read `ip a`, `ip r`.
- You can confirm DNS and connectivity.
