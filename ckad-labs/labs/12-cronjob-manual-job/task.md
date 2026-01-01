Task:
Create a CronJob named ppi that executes a Pod running:
- container name: pi
- image: perl:5
- command: ["perl","-Mbignum=bpi","-wle","print bpi(2000)"]

Configure the CronJob:
- Execute every 5 minutes
- Retain 2 completed Jobs
- Retain 4 failed Jobs
- Never restart the Pod
- Terminate the Pod after 8 seconds

For testing:
- Manually create a Job named ppi-test from CronJob ppi
- Verify Job behavior/completion
