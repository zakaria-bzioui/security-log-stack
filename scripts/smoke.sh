#!/usr/bin/env bash
# Checks that every service answers. Run after `make up`.
set -uo pipefail

fail=0
check() {
  local name="$1" url="$2"
  if curl -fsS --max-time 5 -o /dev/null "$url"; then
    echo "OK   $name"
  else
    echo "FAIL $name ($url)"
    fail=1
  fi
}

check "Loki ready"          http://127.0.0.1:3100/ready
check "Loki rules loaded"   http://127.0.0.1:3100/loki/api/v1/rules
check "Alertmanager"        http://127.0.0.1:9093/-/ready
check "Grafana"             http://127.0.0.1:3000/api/health
exit "$fail"
