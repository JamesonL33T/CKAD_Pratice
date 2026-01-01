#!/usr/bin/env bash
set -euo pipefail

kubectl delete ns \
  web production meta cute-panda \
  netpol-lab nodeselector-lab cm-lab pv-lab \
  ckad-hpa-lab quetzal \
  --ignore-not-found
