# Lab 03.02 — Permissions, Ownership, ACLs, and umask

## Goal
Understand Linux permissions at exam depth: rwx, octal, sticky bit, setuid/setgid, ACLs.

## Step 1 — Create a sandbox
```bash
$ mkdir -p ~/lab03/perms
$ cd ~/lab03/perms
$ touch a.txt
$ ls -l
```

### Expected output (example)
```text
-rw-r--r-- 1 student student 0 ... a.txt
```

## Step 2 — Change permissions (symbolic vs octal)
```bash
$ chmod u+x a.txt
$ ls -l a.txt
$ chmod 644 a.txt
$ ls -l a.txt
```

### Expected output (example)
```text
-rwxr--r-- 1 student student 0 ... a.txt
-rw-r--r-- 1 student student 0 ... a.txt
```

## Step 3 — Ownership
```bash
$ sudo chown root:root a.txt
$ ls -l a.txt
```

### Expected output
```text
-rw-r--r-- 1 root root 0 ... a.txt
```

## Step 4 — setgid directory behavior
```bash
$ sudo mkdir -p /srv/devshare
$ sudo chgrp developers /srv/devshare
$ sudo chmod 2775 /srv/devshare
$ ls -ld /srv/devshare
```

### What it means
- `2` in `2775` sets **setgid** bit on the directory
- New files inherit the directory’s group (`developers`)

### Expected output (example)
```text
drwxrwsr-x 2 root developers 4096 ... /srv/devshare
```

## Step 5 — ACLs (fine-grained permissions)
Install tools if needed:
```bash
$ sudo apt -y install acl
```

Give `dev1` write access without changing the main mode bits:
```bash
$ sudo setfacl -m u:dev1:rwX /srv/devshare
$ getfacl /srv/devshare | sed -n '1,12p'
```

### Expected output (example snippet)
```text
# file: srv/devshare
# owner: root
# group: developers
user::rwx
group::rwx
user:dev1:rwx
mask::rwx
other::r-x
```

## Step 6 — umask
```bash
$ umask
$ umask 027
$ umask
$ touch b.txt
$ ls -l b.txt
```

### Expected output (example)
```text
0022
0027
-rw-r----- 1 student student 0 ... b.txt
```

## Checkpoint
- You can explain `chmod 644`, `755`, `2775`.
- You can use `getfacl/setfacl`.

## Mini-challenge
Create a shared dir where group members can write, and others cannot.
