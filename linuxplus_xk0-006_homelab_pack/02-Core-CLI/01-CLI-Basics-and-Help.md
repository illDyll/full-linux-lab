# Lab 02.01 — CLI Basics, Help, and Navigation

## Goal
Build command-line confidence: navigation, help, and safe habits.

## Prereqs
Ubuntu Server VM with snapshot `M01-baseline`.

## Step 1 — Identify who/where you are
```bash
$ whoami
$ pwd
$ hostname
```

### Expected output (example)
```text
student
/home/student
ubuntu-lab
```

## Step 2 — Explore the filesystem
```bash
$ ls
$ ls -la
$ ls -lah /
```

### What it means
- `-l` long listing
- `-a` include hidden files
- `-h` human-readable sizes

### Expected output (example snippet)
```text
drwxr-xr-x  2 root root  4096 ... bin
... 
```

## Step 3 — Learn to use help correctly
```bash
$ man ls
$ ls --help | head
$ apropos "copy" | head
```

### What it means
- `man` = authoritative manual pages
- `--help` = quick summary
- `apropos` = searches man page descriptions

## Step 4 — Tab completion & history
Try:
- Type `ls /et` then press **Tab**
- Press the **Up arrow** to recall commands

## Step 5 — Safer command habits
1. Before deleting: list what you will delete
2. Use `rm -i` for interactive prompts (while learning)

Example:
```bash
$ mkdir -p ~/lab02
$ cd ~/lab02
$ touch file1 file2
$ ls
$ rm -i file1
```

### Expected output
`rm -i` will prompt:
```text
rm: remove regular empty file 'file1'? 
```

## Checkpoint
- You can find help with `man`, `--help`, and `apropos`.
- You can navigate with `cd`, `pwd`, `ls`.

## Mini-challenge (no notes)
1. Create `~/challenge02`.
2. Create 3 files.
3. Remove 1 file interactively.
