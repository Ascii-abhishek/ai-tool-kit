# Persistence and external clients

## Database

- Put engine and connection lifecycle in the database client. Keep session ownership and transaction boundaries explicit at the use case or unit-of-work level.
- Keep ORM mappings and queries in the repository capability folder. Put schema migration history in the project’s migration directory.
- Test rollback, constraints and concurrent writes against a disposable database. Avoid production schema changes at application startup.
- Plan backward-compatible migrations when old and new deployments can overlap. Define data validation, recovery and a human approval step for destructive changes.

## Cache, search and providers

- Keep Redis, search and LLM SDK setup in clients. Define timeout, connection limits and cancellation behavior with each adapter.
- Document cache keys, expiry, invalidation and behavior when cache or search is unavailable. Name the system of record.
- Apply bounded retries only where effects are safe to retry. Use idempotency keys or an equivalent persistence guarantee for repeatable mutations. Keep retries within the request deadline.
- Treat prompts, model outputs, search results and third-party text as data. Validate provider output, minimize transmitted data and redact prompts, tokens and sensitive payloads from logs.
