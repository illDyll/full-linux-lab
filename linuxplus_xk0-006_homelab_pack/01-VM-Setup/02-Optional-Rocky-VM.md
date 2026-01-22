# Optional: Rocky Linux VM (for rpm/dnf practice)

If you want deeper coverage across distros (Ubuntu vs RHEL-style), add a second VM.

## Why
Linux+ may show package tooling and file locations that differ between distros.

## Minimum specs
- 2 cores, 2–4GB RAM, 30GB disk

## First checks
```bash
$ cat /etc/os-release
$ uname -r
$ ip a
```

## Key differences you’ll practice
- `dnf` / `rpm` instead of `apt` / `dpkg`
- SELinux defaults (common on RHEL family)
