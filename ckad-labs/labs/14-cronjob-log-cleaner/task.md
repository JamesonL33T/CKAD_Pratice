Task:
Create a CronJob in namespace production:
- CronJob name: log-cleaner
- Container name: log
- Image: busybox
- Command: date
- Schedule: every 30 minutes

CronJob requirements:
- 2 completions
- 3 retries on failure
- Terminate if running longer than 30 seconds

Verify execution of the CronJob.
