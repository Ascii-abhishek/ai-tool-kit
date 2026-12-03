---
name: expo-app
description: Design, scaffold, implement and verify an Expo and React Native app for Android, iOS and web with Node.js tooling. Use for greenfield Expo projects, app structure, Expo Router, platform behavior, native dependencies or release readiness.
---

# Expo app

## Defaults

- Use React Native, TypeScript, Expo Router and a supported Expo SDK. Use Node.js for development and build tooling. Use npm and its lockfile for a new app unless the project already uses another manager.
- Keep `src/app/` dedicated to navigation and route definitions. Put product behavior into features, shared UI into reusable components, and integrations at explicit boundaries.
- Design and test the declared platform matrix. Use Expo Go for compatible quick checks and a development build when native behavior matters.
- Keep backend credentials and privileged behavior on the server.

## Load by work

- Scaffolding, layout and dependencies → [Expo scaffold and app layout](references/expo-scaffold-and-app-layout.md).
- Authentication, boundaries and platform behavior → [platform and runtime boundaries](references/platform-and-runtime-boundaries.md).
- CI, native validation and releases → [testing and release verification](references/testing-and-release-verification.md).

## Done

- Run the deterministic local gate. Record independent native and web results for declared targets, with reasons for missing evidence.
- Verify the first journey plus relevant loading, empty, error, accessibility and recovery states.
