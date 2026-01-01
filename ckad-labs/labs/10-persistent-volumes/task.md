Task:
Fix PV/PVC binding and mount the claim into the pod.

- Namespace: pv-lab
- PV: pv-lab-1 (hostPath)
- PVC: data-claim (intentionally won't bind at first)
- Pod: pv-consumer mounts PVC at /data
- Fix manifests so PVC binds and pod runs.
- Verify persistence by writing /data/test.txt, recreating pod, and re-reading the file.
