# Create an Ubuntu Server VM (UTM on macOS)

## Goal
Create a repeatable Ubuntu Server VM with snapshots so you can safely practice.

## Recommended VM specs
- CPU: 2–4 cores
- RAM: 4–8 GB
- Disk: 40–60 GB (expandable)
- Network: NAT (default) + optional Host-Only (advanced)

## Step 1 — Download ISO
Download Ubuntu Server LTS ISO from the official Ubuntu site.

## Step 2 — Create VM in UTM
1. Open UTM → **Create a New Virtual Machine**.
2. Choose **Virtualize** (Apple Silicon) or **Emulate** (only if needed).
3. Select **Linux**.
4. Pick the Ubuntu Server ISO.
5. Set CPU/RAM.
6. Create a virtual disk (e.g., 50GB).
7. Ensure Networking is enabled (NAT is fine).

## Step 3 — Install Ubuntu Server
During installation:
- Create a user (e.g., `student`) and remember the password.
- Enable **OpenSSH server** when prompted.
- Install standard utilities when asked.

## Step 4 — First boot checks
Login and run:

```bash
$ uname -a
$ lsb_release -a 2>/dev/null || cat /etc/os-release
$ ip a
$ df -h
```

### Expected output (examples)
`uname -a` (your kernel version will differ):

```text
Linux ubuntu-lab 6.x.x-xx-generic #... SMP ... aarch64 GNU/Linux
```

`ip a` (interface name will differ):

```text
2: enp0s1: <BROADCAST,MULTICAST,UP,LOWER_UP> ...
    inet 192.168.64.3/24 ...
```

## Step 5 — Update packages

```bash
$ sudo apt update
$ sudo apt -y upgrade
```

### Expected output (example)
You should see package lists fetched and upgrades applied.

## Step 6 — Take a snapshot
In UTM, create a snapshot named: `M01-baseline`.
