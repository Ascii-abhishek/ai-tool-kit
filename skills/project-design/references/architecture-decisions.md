# Architecture decisions

## Product and constraints

- Record actors, one end-to-end journey, failure and recovery behavior, environments, platform support and release owner.
- State deployment units, build and runtime targets, authentication and authorization, accessibility needs, data classification and retention.
- Default to one deployable unit per independently released product. Add queues, caches, search, shared packages or a monorepo when an agreed need justifies the maintenance cost.

## Contracts and boundaries

- Map entry points, business capabilities, state owners, integration adapters and secret locations.
- Define API contracts, error shape, trust boundary, request deadlines and compatibility policy.
- For a Python service plus Expo client, choose an HTTP contract and consistent dev, staging and production origins. Treat published mobile clients as independently upgraded consumers.
- Decide native and browser session behavior, deep-link callbacks and allowed origins. Keep keys for infrastructure and LLM providers on the server.
- Record app IDs, permissions, support matrix and ownership before initializing deployment or store accounts.

## Release evidence

- Plan success, validation, access denial and recovery checks. Specify build artifacts and representative platform checks.
- Establish structured logs, correlation IDs, safe health checks and service alerts when a service will run in production.
- Define rollback or forward recovery before irreversible changes. Capture which operator approves each protected action.
