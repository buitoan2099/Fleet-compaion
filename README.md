# Fleet Companion

A Flutter app (Android + iOS) for fleet drivers: connect to a vehicle through a **custom native plugin** (Pigeon, Kotlin + Swift), see live telemetry, record trips in the background, sync offline-first, and upload incident evidence reliably on bad networks.

The project favours **depth over breadth**: a few hard problems, solved end to end, measured, and explained.

| # | Problem | Key question |
| --- | --- | --- |
| A | Trip recording without data loss | What happens when the app is backgrounded, the screen is off, the OS kills the process, or a permission is revoked mid-trip? |
| B | Offline-first sync, no duplicates, no loss | Network drops, 5xx / timeouts, client retries, app killed with a non-empty queue |
| C | Real-time data without jank | 5 Hz telemetry over platform channels, 1-hour trips with 3,600+ points, low-end devices |
| D | Resumable evidence upload | A 500 MB video drops at 73% – resume from the offset, no duplicate chunks, SHA-256 verified |

## Status

| Area | State |
| --- | --- |
| App shell: flavors (dev/prod), DI, routing, theme light/dark, vi/en localization, adaptive layout (bottom bar / rail) | ✅ Done |
| `vehicle_link` plugin: Pigeon API, Kotlin + Swift simulator, Dart client, unit + channel tests | ✅ Done |
| Plugin example app (`packages/vehicle_link/example`) | 🚧 Dart UI done, native shell to generate |
| Error model: sealed `Result` / `Failure` with mappers for Dio and platform exceptions | ✅ Done |
| Wire plugin into the app (repository, Cubit, dashboard) | 🚧 In progress |
| Sign-in + biometrics, vehicle connection screen | ⏳ Planned |
| EventChannel streams (telemetry, location), background recording (Foreground Service / iOS background location) | ⏳ Planned – problem A, C |
| Drift storage + sync queue with idempotency keys and backoff; mock server with fault injection | ⏳ Planned – problem B |
| Harsh-braking detection, native geofencing, trip history + charts | ⏳ Planned |
| Incident evidence: chunked resumable upload (WorkManager / URLSession background), SHA-256 verification | ⏳ Planned – problem D |
| Crashlytics + FCM alerts with deep links | ⏳ Planned |
| CI (analyze, test, build APK, iOS no-codesign) | ⏳ Planned |

## Tech stack

Flutter 3.47.6 · Dart 3.13.5 · flutter_bloc · get_it + injectable · go_router · freezed · Drift · dio · flutter_map (OpenStreetMap) · fl_chart · gen-l10n · Pigeon 30 · Kotlin coroutines · Swift concurrency · very_good_analysis

## Getting started

Requirements: Flutter 3.47.6, Xcode (iOS 15+), Android Studio recent enough to sync **AGP 9.1** (`compileSdk 37`), CocoaPods.

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build -d
cd ios && pod install && cd ..

flutter run --flavor dev -t lib/main_dev.dart     # dev
flutter run --flavor prod -t lib/main_prod.dart   # prod
```

On a physical device, point the app to the mock server on your machine:

```bash
flutter run --flavor dev -t lib/main_dev.dart --dart-define=API_URL=http://<your-LAN-IP>:8081
```

Default dev URLs: Android emulator `http://10.0.2.2:8081`, iOS Simulator `http://localhost:8081`.

### Mock server

```bash
cd mock_server
PORT=8081 dart run bin/server.dart
```

See [`mock_server/README.md`](mock_server/README.md).

### Code generation

| What changed | Command |
| --- | --- |
| freezed / json / injectable / Drift annotations | `dart run build_runner build -d` |
| `lib/l10n/*.arb` | `flutter gen-l10n` |
| `packages/vehicle_link/pigeons/vehicle_link_api.dart` | `cd packages/vehicle_link && dart run pigeon --input pigeons/vehicle_link_api.dart` |
| Added / removed a Swift file in the plugin | `cd ios && pod install` |

## Architecture

Clean Architecture "lite", feature-first. BLoC/Cubit act as view models; the native plugin is just another data source.

```
lib/app/        composition root: bootstrap, DI, router, flavor config (nothing imports app/)
lib/features/   screens only – presentation (pages, widgets, Cubit/Bloc); no domain/data
lib/modules/    business modules – domain (pure Dart) + data, no UI; public API = modules/<m>/<m>.dart
lib/shared/     infrastructure with Flutter: error mappers, extensions, navigation, preferences (theme/locale AppCubit), storage, theme, UI kit
lib/core/       pure Dart: Result / Failure
packages/vehicle_link/   native plugin (Pigeon) – Kotlin + Swift
mock_server/             Dart shelf server for local development
rules/                   rules for AI coding agents (see below)
```

- Dependencies: `app` → everything; `features` → `shared`, `core`, module barrels; `modules/*/domain` → `core` only; module ↔ module one way (`auth ← vehicle ← location ← trip ← alert · evidence ← sync`). Enforced by `test/architecture_test.dart`.
- Exceptions never leave the data layer: Dio / platform exceptions are mapped to a sealed `Failure` and returned as `Result<T>` (`Ok` / `Err`). `Failure.isRetryable` drives the sync queue's retry policy.
- UI strings come from ARB files (vi + en); the domain never holds user-facing text.

### Native plugin `vehicle_link`

```
Dart  VehicleLinkClient ──HostApi (Pigeon)──► Kotlin / Swift VehicleLinkPlugin ──► VehicleSource
                         ◄──FlutterApi───────                                     ├─ SimulatorSource
                            onConnectionChanged                                   └─ BleObdSource (planned)
```

- Type-safe channel generated by Pigeon from a single definition file.
- Kotlin: `suspend` host methods on a plugin-scoped `CoroutineScope(SupervisorJob() + Dispatchers.Main)`, cancelled on detach; `CancellationException` is always rethrown.
- Swift: `async throws` host methods, `@MainActor` callbacks.
- Native errors use stable codes (`NOT_CONNECTED`, `NOT_SUPPORTED`, `PERMISSION_DENIED`) mapped to `Failure` types in the app.
- The simulator produces deterministic telemetry (city / highway / incident) whose fields map 1:1 to OBD-II PIDs (SAE J1979: `0x0D` speed, `0x0C` RPM, `0x2F` fuel level, `0x05` coolant) and DTCs (SAE J2012, e.g. `P0301`), so a real BLE ELM327 source can replace it behind the same interface.

Details: [`packages/vehicle_link/README.md`](packages/vehicle_link/README.md).

## Testing

```bash
flutter analyze
flutter test                                   # app
cd packages/vehicle_link && flutter test       # plugin: client (mocktail) + channel-level tests
```

Channel-level tests feed the exact bytes native code would return (success, `[code, message, details]` errors, missing handler) to verify the generated Pigeon code without a device.

## Working with AI coding agents

All agent rules live in [`rules/`](rules/README.md), split into layers: global → project → module (→ workflow skills in `.claude/skills/`). `AGENTS.md` and `CLAUDE.md` at the root and in `packages/vehicle_link/` are thin entry points that point there.

New to the project? With Claude Code, run **`/onboard`** – it reads the README, rules, code layout and git history, checks your toolchain, walks one real request through every layer, and suggests first tasks. Other skills: `/verify` (generate, analyze, test), `/gen` (code generation).

## Pinned versions

`freezed 4.0.1` + `analyzer 13.3.0` are pinned so `bloc_test` works with the `test_api` version locked by `flutter_test`. Do not upgrade them before upgrading Flutter.

More setup notes: [`SETUP.md`](SETUP.md).
