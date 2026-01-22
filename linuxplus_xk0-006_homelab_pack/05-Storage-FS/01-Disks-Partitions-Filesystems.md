# Lab 05.01 — Disks, Partitions, Filesystems, and Mounts

## Goal
Practice block devices, partitioning, formatting, and mounting safely in a VM.

## Safety
Use a **new virtual disk** attached to your VM OR a loopback disk file.
This lab uses a loopback file (safe).

## Step 1 — Create a 2GB virtual disk file
```bash
$ mkdir -p ~/lab05
$ cd ~/lab05
$ dd if=/dev/zero of=disk.img bs=1M count=2048 status=progress
$ ls -lh disk.img
```

### Expected output (example)
```text
2048+0 records in
2048+0 records out
2147483648 bytes (2.1 GB, 2.0 GiB) copied ...
-rw-r--r-- 1 student student 2.0G ... disk.img
```

## Step 2 — Attach it as a loop device
```bash
$ sudo losetup -fP --show disk.img
```

### Expected output
A device path like:
```text
/dev/loop0
```

Verify:
```bash
$ lsblk | grep loop
```

## Step 3 — Partition the loop device (GPT + one partition)
```bash
$ sudo parted /dev/loop0 --script mklabel gpt
$ sudo parted /dev/loop0 --script mkpart primary ext4 1MiB 100%
$ lsblk /dev/loop0
```

### Expected output (example)
```text
NAME      MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS
loop0       7:0    0    2G  0 loop
└─loop0p1 259:0    0 2047M  0 part
```

## Step 4 — Make a filesystem
```bash
$ sudo mkfs.ext4 -F /dev/loop0p1
```

### Expected output (example snippet)
You should see `Creating filesystem with ...` and `Writing superblocks...`.

## Step 5 — Mount it persistently
```bash
$ sudo mkdir -p /mnt/labdisk
$ sudo mount /dev/loop0p1 /mnt/labdisk
$ df -h /mnt/labdisk
```

### Expected output (example)
```text
Filesystem      Size  Used Avail Use% Mounted on
/dev/loop0p1    2.0G   ...  ...   ... /mnt/labdisk
```

## Step 6 — /etc/fstab entry (by UUID)
Get UUID:
```bash
$ sudo blkid /dev/loop0p1
```

Example output:
```text
/dev/loop0p1: UUID="xxxx-..." TYPE="ext4" PARTUUID="..."
```

Add to fstab:
```bash
$ UUID=$(sudo blkid -s UUID -o value /dev/loop0p1)
$ echo "UUID=$UUID /mnt/labdisk ext4 defaults 0 2" | sudo tee -a /etc/fstab
$ sudo umount /mnt/labdisk
$ sudo mount -a
$ mount | grep /mnt/labdisk
```

### Expected output
`mount` shows the mount.

## Cleanup (optional)
To detach loop device later:
```bash
$ sudo umount /mnt/labdisk
$ sudo losetup -d /dev/loop0
```

## Checkpoint
- You can create a disk, partition it, format it, mount it, and persist it.
