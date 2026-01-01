# CKAD Refresher Labs

Run:
- make setup   (create all lab environments)
- make cleanup (tear down)
- make reset   (cleanup + setup)

Each lab lives under labs/<nn-name>/ with:
- setup.yaml (broken-by-default environment)
- task.md    (brief task instructions)

https://www.youtube.com/watch?v=DnvaFUI2_oo
RBAC Authorization
There is a Deployment that requires specific RBAC permissions. First, determine the RBAC permissions required by the Deployment scraper running in the namespace cute-panda.
Note: kubectl logs can help you find the required permissions. Next, create a new Service Account named scraper in the namespace cute-panda. Then Check the existing Roles in the namespace cute-panda and bind the most appropriate role to the new service account scraper. Finally, update the Deployment scraper to use the new service account scraper.

https://www.youtube.com/watch?v=Z-gS-N-wM_0
Create a CronJob named ppi that executes a Pod running the following single container:
Name:pi   image:perl:5  command: [“perl”, “-Mbignum=bpi”, “-wle”, “print bpi(2000)”]
Configure the CronJob as follows:
Execute every 5 minutes
Retain 2 completed Jobs
Retain 4 failed Jobs
Never restart the Pod
Terminate the Pod after 8 seconds.
For testing purposes, manually create and execute a job named ppi-test from the CronJob ppi

https://www.youtube.com/watch?v=neUexGAuzSQ
First, update the Deployment ckad00017-deployment in the namespace ckad00017:
To run 3 replicas of Pods
Add the following label to the Pods
Tier:dmz
Then create a NodePort service named rover in the namespace ckad00017 to expose the Deployment ckad00017-deployment on TCP port 81


https://www.youtube.com/watch?v=8FStFM3V1qI
A team tries to apply the hpa manifest, which was originally created on an older cluster located in ~/ckad-hpa.yaml. Task:
Identify the correct API version that should be used. Update the manifest to work on Kubernetes v1.32. Verify that the HPA is created successfully.


https://www.youtube.com/watch?v=C_-W4dAFSQ0&t=2s
Task: Deploy the winter pod to the cluster using the provided yaml spec file at /opt/ckadnov2025/winter.yaml, Retrieve all currently available application logs from the running pod and store them in the file /opt/ckadnov2025/log_Output.txt which has already been created. It is always useful to look at the resources your applications are consuming in a cluster.
Task: From the pods running in namespace cpu-stress, write the name only of the pod that is consuming the most CPU to file /opt/ckadnov2025/pod.txt, which has already been created.

https://www.youtube.com/watch?v=woGOE1X12Bc
A web application requires a specific version of redis to be used as a cache.
Task: Create a pod, and leave it running when complete:
The pod must run in the web namespace. The namespace has already been created
The name of the pod should be cache. Use the Ifccncf/redis image with the 3.2 tag. Expose port 6379


https://www.youtube.com/watch?v=59coJWHVw_Y
Task: Create a CronJob in the production namespace:
That runs a busybox container executing date.
The CronJob runs every 30 minutes. The CronJob must have:
2 completions & 3 retries on failure
Terminate if running longer than 30 seconds. CronJob named log-cleaner and log for container name Verify execution of CronJob.


https://www.youtube.com/watch?v=JNqmwk2uz7k
Task: Please complete the following:
Update the app deployment in the nov2025 namespace with a maxSurge of 5% and a maxUnavailable of 2%. Perform a rolling update of the app deployment, changing the repo/nginx image version 1.13. Rollback the app deployment to the previous version.


https://www.youtube.com/watch?v=EaCPKGsKtVA
You need to scale an existing deployment for availability and create a service to expose the deployment within your infrastructure.
Task. Start with the deployment named nov2025-deployment which has already been deployed to the namespace nov2025. Add the func=webFrontend key/value label to the pod template metadata to identify the pod for the service definition. Have 4 replicas.
Next, create and deploy in namespace nov2025 a service that accomplishes the following:
Is of type NodePort & Name of Berry. Exposes the service on TCP port 8080.
Mapped to pods defined by the specification of nov2025-deployment


https://www.youtube.com/watch?v=ikhC1M2Lkbw&t=9s
A pod within the Deployment named dev-deployment and in namespace meta is logging errors.
Look at the logs identify errors messages. Find errors, including User
‘System:serviceaccount:meta:default” cannot list resource “deployment”[...] in the namespace meta
Update the Deployment dev-deployment to resolve the errors in the logs of the pod.
The dev-deployments manifest can be found at -/dev-deployment.yaml


https://www.youtube.com/watch?v=eaq0Mlim8ng
You are tasked with deploying a pod that uses sensitive credentials stored in Kubernetes Secret. Create a Secret named db-credentials in the default namespace with the following key-value pairs: username: admin password: P@ssw0rd123. Create a Pod named env-secret-pod that runs a single container using the image busybox, and keeps running (sleep 3600). The container should expose the Secret values as environment variables:
Environment variable DB_USER should use the value from username
Environment variable DB_PASS should use the value from password
Verify the environment variables are correctly set inside the pod


https://www.youtube.com/watch?v=ok4DR3BCPAA
Task: Modify the existing Deployment named hotfix-deployment running in namespace quetzal so that its containers:
Run with user ID 30000 and Privilege escalation is forbidden
The broker-deployment is manifest file can be found at ~/broker-deployment/hotfix-deployment.yaml



https://www.youtube.com/watch?v=mhFxH657lpw
A Dockerfile has been prepared at ~/home/Dockerfile
Using the prepared Dockerfile, build a container image with the name devmac and Tag 3.0.
To install use the tool of your choice (docker, podman)
Please do not push the build image to a registry, run a container or otherwise consume it.
Using the tool of your choice export the built container image in OCI-format and store it at -/human-stork/devmac-3.0.tar


https://www.youtube.com/watch?v=Xz-BLzHS_m4
An application named webapp has two versions in namespace production, v1 and v2. Both version must be accessible over Service named webapp-svc
Approximately 80% of traffic should be routed to v1
Approximately 20% of traffic should be routed to v2
Use only Kubernetes native objects.
Do not use Ingress, Service Mesh or external load balancers . Configure the required Kubernetes resources to satisfy the above requirements.

Network Policy in namespace netpol-lab
A frontend application must communicate with a backend API.
Traffic between the pods is currently blocked due to network policies.

Your task:
Identify why traffic is blocked
Fix or create a NetworkPolicy so:
Frontend pods can access backend pods on TCP port 80
All other traffic remains denied

Nodeselector task in namespace nodeselector-lab
A pod must run on nodes dedicated to “special” workloads. A node label is required.

Your task:
Identify why the pod is Pending
Fix it using nodeSelector (either by editing the pod/deployment or labeling a node)

Configmap namespace cm-lab
Inject ConfigMap values into a Pod/Deployment using:
Your task:
environment variables
mounted files
—-Rollout (should be broken)
kubectl apply -f /cm-inject-lab.yaml
kubectl -n cm-lab rollout status deploy/cm-consumer







Persistent Volumes namespace pv-lab
Goal (your task later)

Create or fix PV/PVC binding
Mount the PVC into a Pod
Verify data persists (after pod recreation)
This uses hostPath (works well on single-node labs like k3s).

