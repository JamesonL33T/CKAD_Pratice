Task:
Start with the deployment named nov2025-deployment (already deployed in namespace nov2025).

1) Update the pod template metadata labels:
- func=webFrontend

2) Scale the deployment:
- replicas: 4

3) Create a NodePort service in namespace nov2025:
- Name: Berry
- Expose on TCP port 8080
- Select pods from nov2025-deployment via labels

Verify service endpoints and NodePort exposure.
