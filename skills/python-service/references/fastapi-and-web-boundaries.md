# FastAPI and web boundaries

## API and lifecycle

- Wire the app, clients and resource cleanup in the composition root. Prefer FastAPI lifespan for resources used across requests.
- Group HTTP routes and wire schemas under `api/v1/` and apply a stable public prefix such as `/api/v1` at router registration. Introduce a new version for breaking contract changes with an explicit migration plan. Share the services and repositories across versions. [FastAPI routers](https://fastapi.tiangolo.com/tutorial/bigger-applications/)
- Keep endpoint handlers thin. Validate input, authorize the resource action, invoke the use case and translate its result or domain errors.
- Use async-compatible libraries from async endpoints and keep blocking work off the event loop. Close per-request sessions and use a bounded execution model for longer jobs.
- Expose minimal live and ready signals where the deployment needs them. Keep internals, raw exceptions and credentials out of responses.

## Server-rendered UI

- Keep page routes, templates and static files within `web/` for a server-rendered app. Put HTML under `web/templates/` and CSS, JS and images under explicit static folders.
- Resolve assets relative to the installed package and verify wheel contents and route rendering from an installed build. Keep secrets and source-only configuration outside the static mount.
- Pass intentional template data, escape user input and add CSRF protection to session-authenticated form writes. Test rendered pages, static assets, authorization and accessibility paths.
- For an independently shipped Expo client, use a versioned HTTP contract and keep client UI in the Expo project.
