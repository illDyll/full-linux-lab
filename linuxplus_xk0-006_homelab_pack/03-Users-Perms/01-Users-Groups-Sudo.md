# Lab 03.01 — Users, Groups, and sudo

## Goal
Create users/groups safely and understand privilege boundaries.

## Step 1 — Inspect current identity and groups
```bash
$ id
$ groups
```

### Expected output (example)
```text
uid=1000(student) gid=1000(student) groups=1000(student),27(sudo)
```

## Step 2 — Create a new group and user
```bash
$ sudo groupadd developers
$ sudo useradd -m -s /bin/bash dev1
$ sudo usermod -aG developers dev1
$ sudo passwd dev1
```

### What it means
- `-m` creates a home directory
- `-s` sets the login shell
- `-aG` appends groups (do not forget `-a`)

## Step 3 — Verify
```bash
$ getent passwd dev1
$ id dev1
$ ls -ld /home/dev1
```

### Expected output (example)
```text
dev1:x:1001:1001::/home/dev1:/bin/bash
uid=1001(dev1) gid=1001(dev1) groups=1001(dev1),1002(developers)
drwxr-x--- 2 dev1 dev1 4096 ... /home/dev1
```

## Step 4 — sudo rules (safe viewing)
```bash
$ sudo -l
$ sudo cat /etc/sudoers | head
$ sudo ls /etc/sudoers.d
```

### Expected output
`sodo -l` will show what you can run as root.

## Checkpoint
- You can create a user and add them to a group.
- You can verify with `id` and `getent`.

## Mini-challenge
Create `ops1` user, group `ops`, add `ops1` to `ops`.
