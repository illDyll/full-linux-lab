# Lab 05.02 — LVM + Swap (Loopback Safe)

## Goal
Create PV/VG/LV, format, mount, extend, and manage swap.

## Step 1 — Create a new 1GB disk file
```bash
$ cd ~/lab05
$ dd if=/dev/zero of=lvm.img bs=1M count=1024 status=progress
$ sudo losetup -fP --show lvm.img
```

Assume it returned `/dev/loop1`.

## Step 2 — Create an LVM physical volume
```bash
$ sudo pvcreate /dev/loop1
$ sudo pvs
```

### Expected output (example)
```text
PV         VG   Fmt  Attr PSize   PFree
/dev/loop1       lvm2 ---  1020.00m 1020.00m
```

## Step 3 — Create VG and LV
```bash
$ sudo vgcreate vg_lab /dev/loop1
$ sudo lvcreate -n lv_data -L 600M vg_lab
$ sudo lvs
```

### Expected output (example)
```text
LV      VG     Attr       LSize
lv_data vg_lab -wi-a----- 600.00m
```

## Step 4 — Make filesystem + mount
```bash
$ sudo mkfs.ext4 -F /dev/vg_lab/lv_data
$ sudo mkdir -p /mnt/lvdata
$ sudo mount /dev/vg_lab/lv_data /mnt/lvdata
$ df -h /mnt/lvdata
```

## Step 5 — Extend the LV + filesystem
Extend LV by 200M:
```bash
$ sudo lvextend -L +200M /dev/vg_lab/lv_data
$ sudo resize2fs /dev/vg_lab/lv_data
$ df -h /mnt/lvdata
```

### Expected output
`df` shows larger size.

## Step 6 — Swap file (common on VMs)
Create 512M swap file:
```bash
$ sudo fallocate -l 512M /swapfile_lab
$ sudo chmod 600 /swapfile_lab
$ sudo mkswap /swapfile_lab
$ sudo swapon /swapfile_lab
$ swapon --show
```

### Expected output (example)
```text
NAME           TYPE SIZE USED PRIO
/swapfile_lab  file 512M   0B   -2
```

Persist swap in `/etc/fstab`:
```bash
$ echo "/swapfile_lab none swap sw 0 0" | sudo tee -a /etc/fstab
```

## Checkpoint
- You can create PV/VG/LV and extend it.
- You can create and persist swap.
