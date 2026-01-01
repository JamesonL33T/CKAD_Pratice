Task:
In namespace nov2025:

1) Update Deployment app rollingUpdate strategy:
- maxSurge: 5%
- maxUnavailable: 2%

2) Perform a rolling update of Deployment app:
- Change image to repo/nginx:1.13 (or equivalent tag if repo/nginx isn't available in your lab)

3) Roll back Deployment app to the previous revision.

Notes:
- Changing maxSurge/maxUnavailable alone does NOT create a new revision.
- Ensure there is a previous revision before attempting rollback.
