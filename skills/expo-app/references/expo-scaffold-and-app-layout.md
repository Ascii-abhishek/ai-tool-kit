# Expo scaffold and app layout

## Scaffold

- Choose a Node.js LTS release supported by both the SDK and the scaffolder. Check `node --version` in the same shell that will run the scaffolder. Record the Node.js version in the project and CI. Record the scaffolder version and template in the approved design. [Expo SDK compatibility](https://docs.expo.dev/versions/latest/)
- From the parent directory, use `npx --yes "create-expo-app@$scaffolder_version" "$project_dir" --template "$expo_template" --no-install --no-agents-md` for a release that exposes those flags. Use a pinned matching default Router template. Verify available flags with the pinned CLI before scaffolding. Review the generated package scripts, config and Git state before install. [create-expo-app command](https://docs.expo.dev/more/create-expo/)
- Run `npm install` for the first reviewed dependency set and commit `package-lock.json`. Use `npm ci` for repeatable CI installs. Add native and Expo packages through `npx expo install <package>` to use versions compatible with the SDK. Review dependency changes. [Expo library installation](https://docs.expo.dev/workflow/using-libraries/)
- Set display name, scheme and approved iOS bundle ID and Android package ID. Keep dev, staging and production identifiers and origins explicit when environments coexist.

## Layout

```text
expo-project/
├── app.json                          # app config, IDs and plugins
├── package.json
├── package-lock.json
├── tsconfig.json
├── assets/                           # app icons, fonts and shared media
├── src/
│   ├── app/                          # Expo Router layouts and routes
│   ├── components/                    # shared UI and design tokens
│   ├── features/
│   │   └── projects/                 # screens, hooks and feature behavior
│   └── lib/
│       ├── api/                       # HTTP transport and error mapping
│       ├── config/                    # typed public environment
│       └── storage/                   # platform storage adapters
└── tests/
```

- Preserve a single Router root. Move an existing root `app/` coherently if adopting `src/app/`. Pass routing parameters to feature screens and leave non-route modules outside the route tree. [Expo Router source layout](https://docs.expo.dev/router/reference/src-directory/)
- Place platform variants outside routes where practical. Give shared elements a stable interface and create platform-specific implementations where behavior differs.
- Add shared state, a design-system package or a workspace only once the project has an identified need. Keep server state, local UI state and persisted state under clear ownership.
