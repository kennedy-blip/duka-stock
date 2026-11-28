# DukaStock

Offline-first retail inventory, customer credit (deni), POS and till reconciliation for Kenyan shops. Built in Dart + Flutter.

## Features
- Quick sales by Cash, M-Pesa or Credit with automatic stock deduction.
- SKU catalogue, buying/selling prices, low-stock indicators and expiry warnings.
- Customer credit limits, balances and partial repayments.
- Cash and M-Pesa expected-vs-counted shift reconciliation and petty cash.
- Owner / attendant role switch and three appearance themes.
- Local persistence with SharedPreferences for offline use.

## Run locally
```bash
flutter create . --platforms=android,web
flutter pub get
flutter run
``

## Web / Vercel
```bash
flutter build web --release --wasm
``
Generate the platform scaffolding once with `flutter create . --platforms=android,web`, then deploy the generated `build/web` directory as a static site. Configure Vercel build command as `flutter build web --release --wasm` and output directory as `build/web`; use a Flutter-enabled build environment or build in GitHub Actions and deploy the artifact.

## Android
```bash
flutter build apk --release
``
GitHub Actions runs analysis, tests, WebAssembly web build and APK build. Successful pushes to `main` publish the APK under the `DukaStock-latest` release tag.

## Important operational notes
This starter persists records on the current device. SharedPreferences is suitable for a compact single-device prototype, not a multi-user accounting database. Before production rollout, add encrypted SQLite/Drift storage, authenticated cloud backup/synchronization, immutable audit events, receipt exports and tested role enforcement. Attendant restrictions in this UI are convenience controls, not a security boundary.
