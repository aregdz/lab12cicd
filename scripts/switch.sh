#!/usr/bin/env bash
set -euo pipefail
TARGET="${1:?blue or green required}"
EXPECTED="${2:?expected version required}"
if [[ "$TARGET" != "blue" && "$TARGET" != "green" ]]; then exit 2; fi
PREVIOUS="$(kubectl get service lab12 -o jsonpath='{.spec.selector.color}')"
echo "SWITCH: previous=$PREVIOUS target=$TARGET"
kubectl patch service lab12 --type=merge -p "{\"spec\":{\"selector\":{\"app\":\"lab12\",\"color\":\"$TARGET\"}}}"
if bash scripts/check.sh lab12 "$EXPECTED" 18080; then
  echo "SWITCH PASS: active=$TARGET version=$EXPECTED"
else
  echo "SWITCH CHECK FAILED: restoring $PREVIOUS"
  kubectl patch service lab12 --type=merge -p "{\"spec\":{\"selector\":{\"app\":\"lab12\",\"color\":\"$PREVIOUS\"}}}"
  # Health verification of the restored environment is handled by the caller.
  echo "ROLLBACK COMPLETED: active=$PREVIOUS"
  exit 1
fi
