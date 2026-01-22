# CompTIA Linux+ (XK0-006) Home Lab Pack (Step-by-Step)

This lab pack is a **ground-up, hands-on** practice system designed to build baseline Linux administration confidence and map directly to the **CompTIA Linux+ (XK0-006)** objective areas.

You’ll build a safe home lab (VMs + snapshots), then work through guided labs with:
- **Exact commands** to run
- **Why each command matters**
- **Expected output examples** (with notes where your system may differ)
- **Checkpoints** to verify you did it correctly
- **Mini-challenges** to turn knowledge into speed (exam-style)

> Note on the exam code: you wrote “XRK-006”. The CompTIA Linux+ exam code is typically written as **XK0-006**. This pack targets **XK0-006**.

## What you need
- A Mac (Intel or Apple Silicon) with at least **16GB RAM** recommended (8GB works with lighter settings)
- **UTM** (Apple Silicon-friendly) *or* VirtualBox/VMware Fusion
- Ubuntu Server LTS ISO (recommended) + optional Rocky Linux ISO
- Internet access for package installs (you can also mirror packages later)

## Recommended lab topology
- **VM1: Ubuntu Server** (primary)
- **VM2: Rocky Linux** (optional, for rpm/dnf practice)
- Optional: a tiny “attacker” VM (Kali) *only* if you want deeper security practice

## How to use this pack
1. Start in: `00-Start-Here/01-How-to-Use-This-Pack.md`
2. Build your VM(s): `01-VM-Setup/`
3. Run labs in order. Each lab folder contains:
   - A step-by-step guide (Markdown)
   - A verification checklist
   - Optional helper scripts in `/scripts`

## Estimated pace (you can compress)
- Normal pace: **14–21 days** (60–90 minutes/day)
- Aggressive pace: **10–14 days** (2–3 hours/day)
- Exam-cram pace: **7–10 days** (3+ hours/day)

## Safety rules
- These labs are designed for **VMs only**.
- Use snapshots before any “risky” lab.
- Do not run destructive commands on your host OS.

---

If you want, after you finish 3–4 modules, I can generate a **custom PBQ-style pack** based on where you felt slow.
