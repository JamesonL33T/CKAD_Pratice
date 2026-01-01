Task:
Traffic from frontend to backend is blocked due to NetworkPolicy.

- Fix NetworkPolicy so:
  - frontend → backend works on TCP port 80
  - all other traffic remains denied
- Do NOT delete existing policies.
