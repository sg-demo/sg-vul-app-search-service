#!/usr/bin/env bash
# Validates deploy/values.yaml against the platform team's required keys.
set -euo pipefail
f=deploy/values.yaml
status=0
for key in resources.limits.memory livenessProbe.httpGet.path readinessProbe.httpGet.path; do
  top=${key%%.*}
  if ! grep -q "^${top}:" "$f"; then
    echo "::error file=$f::missing required key: $key"
    status=1
  fi
done
if [ "$status" -ne 0 ]; then
  echo "deploy config check failed"
fi
exit $status
