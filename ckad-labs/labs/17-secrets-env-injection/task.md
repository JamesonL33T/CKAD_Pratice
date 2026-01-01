Task:
Deploy a pod that uses sensitive credentials stored in a Kubernetes Secret.

1) Create a Secret named db-credentials in the default namespace with:
- username: admin
- password: P@ssw0rd123

2) Create a Pod named env-secret-pod:
- Image: busybox
- Keeps running (sleep 3600)
- Expose secret values as env vars:
  - DB_USER from username
  - DB_PASS from password

3) Verify environment variables inside the pod.
