Task:
Update the Deployment ckad00017-deployment in namespace ckad00017:
- Run 3 replicas
- Add label to Pod template: Tier=dmz

Then create a NodePort Service named rover in namespace ckad00017:
- Expose the Deployment on TCP port 81

Verify:
- Service type is NodePort
- Service port is 81/TCP
- Endpoints exist and traffic routes to the pods
