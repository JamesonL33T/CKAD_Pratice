Task: RBAC Authorization

There is a Deployment that requires specific RBAC permissions.
1) Determine the RBAC permissions required by the Deployment scraper in namespace cute-panda.
   Hint: kubectl logs can help you find the required permissions.
2) Create a ServiceAccount named scraper in namespace cute-panda.
3) Check existing Roles in namespace cute-panda and bind the most appropriate Role to the new ServiceAccount.
4) Update the Deployment scraper to use the new ServiceAccount scraper.
