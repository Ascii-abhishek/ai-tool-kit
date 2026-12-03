# Platform and runtime boundaries

## App and server

- Expose only public configuration through `EXPO_PUBLIC_*`. Treat values shipped in app config and bundles as visible. Keep service credentials, app signing credentials and provider API keys outside client code and config. [Expo environment variables](https://docs.expo.dev/guides/environment-variables/)
- Validate endpoints and track dev, staging and production origins in configuration. Account for emulator, device and browser networking. Use HTTPS beyond controlled local development.
- Keep resource authorization on the backend. Model session expiry, sign-out, revocation and permission denial in the UI.
- Use platform-backed secure storage for native session material when needed. For web, design storage against the browser threat model. Prefer server-managed HttpOnly cookies when the architecture supports them and address CSRF and allowed origins.
- Validate deep-link callback scheme, allowed origins and destination parameters. Use a supported auth library and PKCE for native OAuth where applicable. Test cold starts, cancellation and restored sessions.
- Define API timeouts, cancellation and retry semantics. Support a clear offline/error state when the network is unavailable. Add persistent offline writes only with an explicit data conflict policy.

## Native and web differences

- Test real permission behavior and hardware on representative devices. Test browser focus, keyboard navigation and responsive layouts for web.
- Use config plugins and a development build when a change needs native modules or runtime configuration. Record whether native directories are generated or checked in and follow that policy when changing them.
- Review support for each library on every declared target. Use intentional platform files or capability checks when a feature differs. [Expo development builds](https://docs.expo.dev/develop/development-builds/introduction/)
