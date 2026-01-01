#!/usr/bin/env bash
set -euo pipefail

echo "[prep] Creating /opt/ckadnov2025 and required files..."
sudo mkdir -p /opt/ckadnov2025
sudo touch /opt/ckadnov2025/log_Output.txt
sudo touch /opt/ckadnov2025/pod.txt

# winter.yaml used by the "deploy winter pod" task
sudo tee /opt/ckadnov2025/winter.yaml >/dev/null <<'YAML'
apiVersion: v1
kind: Pod
metadata:
  name: winter
  namespace: default
spec:
  containers:
  - name: winter
    image: busybox
    command: ["sh","-c","i=0; while true; do echo \"winter-log line=$i\"; i=$((i+1)); sleep 2; done"]
YAML

echo "[prep] Creating ~/home/Dockerfile for the OCI export task..."
mkdir -p ~/home
cat <<'DOCKER' > ~/home/Dockerfile
FROM registry.access.redhat.com/ubi9/ubi-minimal
LABEL purpose="ckad-practice-image-export"
RUN microdnf install -y shadow-utils && microdnf clean all
RUN useradd -u 10001 devuser
USER devuser
CMD ["sh"]
DOCKER

echo "[prep] Done."
