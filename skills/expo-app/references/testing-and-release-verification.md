# Testing and release verification

## Deterministic gate

1. Run `npm ci` on the supported Node.js version. Keep the Expo-compatible package lock under review.
2. Run `npm run lint` with an explicit lint script.
3. Run `npm run typecheck` with `tsc --noEmit` as the project script for a standard single app.
4. Run `npm run test:ci` with a configured Jest CI command and the compatible `jest-expo` preset. Use React Native Testing Library for behavior and interaction tests. [Expo unit testing](https://docs.expo.dev/develop/unit-testing/)
5. Run `npm run build:web` with `expo export --platform web` if web is a declared target. Define equivalent build or bundle checks for other declared outputs.

- Declare those scripts in `package.json` and wire them into the single `verify` command or existing CI gate. Keep optional diagnostics such as `expo-doctor` pinned if required by CI.
- Test the happy path, error and loading states, permissions, deep links and accessibility behavior. Use controlled fixtures and test accounts.

## Platform and release evidence

- For Android and iOS, build and smoke-test a representative development or release artifact on the approved toolchain or build service. Record device or simulator, platform version, build profile and candidate SHA.
- Capture app ID, environment, artifact version, build status and update compatibility. Test browser navigation and direct URLs when web is supported.
- Obtain approval before publishing to a store, deploying production web builds or shipping production updates. Preserve signing credentials outside agent workers.
- When using OTA updates, honor channels and native runtime compatibility. Native changes require a compatible binary. Record the known good artifact or update, rollback eligibility and operator steps. [Expo runtime versions](https://docs.expo.dev/eas-update/runtime-versions/)
