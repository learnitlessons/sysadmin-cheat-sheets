# Bash for sysadmins

```bash
#!/usr/bin/env bash
set -euo pipefail                    # stop on errors, unset vars, failed pipes

# Loop over files / hosts
for f in /var/log/*.log; do gzip -k "$f"; done
while read -r host; do ssh -o ConnectTimeout=3 "$host" uptime; done < hosts.txt

# Function: return is a status (0-255), not data. Print data, capture with $(...)
dir_size() { du -sm "$1" | cut -f1; }
size=$(dir_size /var/log)
echo "log folder: ${size} MB"

# Always quote variables; test before you delete
[[ -d "$target" ]] || { echo "missing $target" >&2; exit 1; }
find /tmp -type f -mtime +7 -print      # look first ...
# find /tmp -type f -mtime +7 -delete   # ... then delete

# Cleanup on exit
tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT
```
