Task:
Inject ConfigMap values into the workload.

- Namespace: cm-lab
- Deployment: cm-consumer
- ConfigMap: webapp-config contains:
  - APP_MODE
  - LOG_LEVEL
  - app.properties (file content)
- Update the Deployment so:
  - APP_MODE and LOG_LEVEL are available as environment variables
  - app.properties is mounted at /etc/webapp/app.properties
- Verify logs show the values and file contents.
