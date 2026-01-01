Task:
An application named webapp has two versions in namespace production: v1 and v2.
Both versions must be accessible via Service webapp-svc.

- Approximately 80% of traffic should be routed to v1
- Approximately 20% of traffic should be routed to v2
- Use only Kubernetes native objects (no Ingress, no service mesh, no external LB)

Note: Setup intentionally starts with the Service selecting only v1.
