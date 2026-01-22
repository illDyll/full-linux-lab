# Lab 04.01 — Processes, Jobs, and Resource Control

## Goal
Control processes, find bottlenecks, and understand job management.

## Step 1 — View processes
```bash
$ ps aux | head
$ top -b -n 1 | head
```

### What it means
- `ps aux` snapshot
- `top` live view (`-b -n 1` = one batch snapshot)

## Step 2 — Jobs (foreground/background)
```bash
$ sleep 300
```
Press `Ctrl+Z` to stop it, then:
```bash
$ jobs
$ bg %1
$ jobs
$ fg %1
```

### Expected output (example)
```text
[1]+  Stopped                 sleep 300
[1]+  Running                 sleep 300 &
```

## Step 3 — Signals and kill
In another terminal or after backgrounding:
```bash
$ pgrep sleep
$ kill -TERM <PID>
```

If needed:
```bash
$ kill -KILL <PID>
```

## Step 4 — nice/renice
Start a CPU burner:
```bash
$ yes > /dev/null &
$ pgrep yes
$ ps -o pid,ni,comm -p <PID>
$ sudo renice -n 10 -p <PID>
$ ps -o pid,ni,comm -p <PID>
$ killall yes
```

### Expected output (example)
`renice`:
```text
<PID> (process ID) old priority 0, new priority 10
```

## Checkpoint
- You can move jobs between fg/bg.
- You can signal and adjust nice levels.

## Mini-challenge
Start 2 background jobs, list them, and terminate only one.
