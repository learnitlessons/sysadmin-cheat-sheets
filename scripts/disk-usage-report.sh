#!/usr/bin/env bash
# Read-only: the 15 biggest folders under a path (default /). Usage: ./disk-usage-report.sh /var
set -euo pipefail
root="${1:-/}"
df -hT "$root"
du -xh "$root" --max-depth=2 2>/dev/null | sort -h | tail -15
