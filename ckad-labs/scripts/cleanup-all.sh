#!/usr/bin/env bash
set -euo pipefail

kubectl delete ns \
  web production meta cute-panda quetzal \
  netpol-lab nodeselector-lab cm-lab pv-lab ckad-hpa-lab \
  ckad00017 nov2025 cpu-stress \
  --ignore-not-found

echo "Cleanup complete."
