#!/usr/bin/env bash
# Appends fake sshd/sudo lines to logs/auth.log so you can see the dashboard and alerts fire.
# Uses documentation IP ranges (RFC 5737). Nothing leaves your machine.
set -euo pipefail

LOG="${1:-logs/auth.log}"
mkdir -p "$(dirname "$LOG")"

ts() { date '+%b %e %H:%M:%S'; }
host="lab-server"

for i in $(seq 1 12); do
  user=$(printf '%s\n' root admin ubuntu test oracle | sed -n "$(( (i % 5) + 1 ))p")
  echo "$(ts) $host sshd[$((2000 + i))]: Failed password for invalid user $user from 203.0.113.50 port $((40000 + i)) ssh2" >> "$LOG"
done

for _ in 1 2 3 4 5; do
  echo "$(ts) $host sudo: pam_unix(sudo:auth): authentication failure; logname=dev uid=1000 euid=0 tty=/dev/pts/0 ruser=dev rhost= user=dev" >> "$LOG"
  echo "$(ts) $host sudo: dev : sudo authentication failure" >> "$LOG"
done

echo "$(ts) $host sshd[3100]: Accepted password for root from 198.51.100.7 port 51234 ssh2" >> "$LOG"
echo "$(ts) $host useradd[3200]: new user: name=backdoor, UID=1002, GID=1002, home=/home/backdoor, shell=/bin/bash" >> "$LOG"

echo "Wrote simulated events to $LOG"
