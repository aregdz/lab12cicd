#!/usr/bin/env bash
set -euo pipefail
SERVICE="${1:?service name expected}"
EXPECTED="${2:?expected version expected}"
PORT="${3:-18080}"
LOG="/tmp/lab12-pf-${PORT}.log"
kubectl port-forward "svc/${SERVICE}" "${PORT}:80" > "$LOG" 2>&1 &
PID=$!
trap 'kill "$PID" 2>/dev/null || true' EXIT
for i in $(seq 1 40); do
  if curl -fsS --max-time 2 "http://127.0.0.1:${PORT}/health" > "/tmp/lab12-${PORT}.json" 2>/dev/null; then
    if python3 - "$EXPECTED" "/tmp/lab12-${PORT}.json" <<'PY'
import json,sys
with open(sys.argv[2], encoding="utf-8") as f:
    got=json.load(f)
assert got["status"]=="ok" and got["version"]==sys.argv[1],got
print("SMOKE PASS: status=ok, version="+sys.argv[1])
PY
    then
      exit 0
    fi
  fi
  sleep 0.5
done
echo "SMOKE FAIL: service=$SERVICE expected=$EXPECTED"
cat "$LOG" || true
exit 1
