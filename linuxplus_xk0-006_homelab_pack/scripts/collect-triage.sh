#!/usr/bin/env bash
set -euo pipefail

OUTDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/../logs"
mkdir -p "$OUTDIR"
TS="$(date -Is | tr ':' '-')"
OUT="$OUTDIR/triage-$TS.txt"

{
  echo "=== TRIAGE REPORT ==="
  echo "Timestamp: $(date -Is)"
  echo "Hostname: $(hostname)"
  echo
  echo "--- OS ---"
  cat /etc/os-release 2>/dev/null || true
  echo
  echo "--- Kernel ---"
  uname -a
  echo
  echo "--- Uptime ---"
  uptime
  echo
  echo "--- CPU/Memory ---"
  free -h || true
  echo
  echo "--- Disk ---"
  df -h || true
  echo
  echo "--- Block devices ---"
  lsblk || true
  echo
  echo "--- Networking ---"
  ip a || true
  echo
  ip r || true
  echo
  echo "--- Listening ports ---"
  ss -tulpen || true
  echo
  echo "--- systemd failed units ---"
  systemctl --failed --no-pager || true
  echo
  echo "--- Last 50 journal lines ---"
  journalctl -b --no-pager | tail -n 50 || true
} | tee "$OUT"

echo "Wrote: $OUT"
