# Linux+ Drill Sheet (Daily Speed Practice)

Use this like a gym workout. Time yourself.

## Drill A — Navigation + files (5 minutes)
1. Create `~/drills/a` and `~/drills/b`.
2. Create files `one two three` in `a`.
3. Copy `a` to `b` preserving attributes.
4. Find all files named `two` under `~/drills`.

Commands you should know:
- `mkdir -p`, `touch`, `cp -a`, `find`

## Drill B — Text parsing (5 minutes)
Given `/var/log/syslog` or journal output:
1. Print last 50 lines.
2. Filter for `error` case-insensitive.
3. Count matches.

Commands:
- `tail`, `grep -i`, `wc -l`

## Drill C — Users/permissions (7 minutes)
1. Create user `testu` with home.
2. Create group `testg`.
3. Add user to group.
4. Create `/srv/testshare` group-writable with setgid.

Commands:
- `useradd`, `groupadd`, `usermod`, `chmod 2775`

## Drill D — Storage (10 minutes)
1. Create a 512M loop disk.
2. Partition it.
3. Format ext4.
4. Mount at `/mnt/drill`.

Commands:
- `dd`, `losetup -fP --show`, `parted`, `mkfs.ext4`, `mount`

## Drill E — systemd (7 minutes)
1. Check status of `ssh`.
2. Restart it.
3. View logs since boot.

Commands:
- `systemctl status/restart`, `journalctl -b -u`

## Drill F — Networking (7 minutes)
1. Show IPs and routes.
2. Test DNS.
3. List listening ports.

Commands:
- `ip a`, `ip r`, `getent hosts`, `ss -tulpen`
