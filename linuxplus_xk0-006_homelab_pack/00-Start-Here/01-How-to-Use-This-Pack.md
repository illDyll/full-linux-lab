# How to Use This Pack

## Golden workflow
1. **Read** the lab goal and prerequisites.
2. **Snapshot** your VM.
3. **Run** each step exactly.
4. Compare your output to the expected output example.
5. Complete the **checkpoint** section.
6. Do the **mini-challenge** without looking.

## How to handle "expected output" differences
Linux output varies by:
- distro and version
- hostname
- interface names (e.g., `ens33`, `enp0s1`)
- kernel version

So every lab includes:
- A **typical output** sample
- A short note about what differences are normal

## Conventions used
- Commands you type start with `$` (regular user) or `#` (root).
- Output examples are shown under the command.

## Snapshot naming
Use this format:
- `M01-baseline`
- `M02-cli-done`
- `M05-storage-pre`

## If you get stuck
1. Read the Troubleshooting module: `10-Troubleshooting/`
2. Use `scripts/collect-triage.sh` to grab logs.
3. Revert to your last snapshot and retry.
