# AGENTS.md — iOS-demo

Guidance for cloud and local agents working in this repository.

## Git workflow

We push to **`main`** directly. **Do not open pull requests** for this repository unless a human explicitly asks for one.

## Repository

- **Purpose:** Placeholder / demo repo for iOS-related work with **Flutter** on **macOS** Cloud Agent environments.
- **Default branch:** `main`
- **Layout today:** No application source yet — only Cloud Agent environment config under `.cursor/`.

## Cloud Agent environment

Environment config is **in code**:

| Path | Role |
|------|------|
| `.cursor/environment.json` | macOS platform, default **Xcode 27**, `baseInstall` hook |
| `.cursor/scripts/flutter-base-install.sh` | Pinned **Flutter 3.50.3** (stable, arm64), iOS precache, `flutter`/`dart` on `PATH` |

The saved Cloud environment should point `repoFile` at `.cursor/environment.json`. **Builds** read that file from `main`; **activate** a succeeded build before expecting Flutter on a **new** agent.

To upgrade Flutter, edit version + SHA256 in `flutter-base-install.sh`, merge to `main`, rebuild, and activate.

## Toolchain (after an activated build or local setup)

- **OS:** macOS (Apple silicon)
- **Xcode:** major **27** (from environment.json)
- **Flutter:** **3.50.3** stable via `baseInstall` — not necessarily present on a long-running agent started before the latest activated build

Quick checks:

```bash
flutter --version
flutter doctor
xcodebuild -version
```

## Working in this repo

- **Scope:** Prefer small, focused changes. The tree is empty until a Flutter (or native iOS) app is added.
- **Environment changes:** Edit `.cursor/environment.json` and/or `.cursor/scripts/`; do not rely on dashboard-only scripts once `repoFile` is set.
- **`install` / `start`:** Currently empty in `environment.json`. When the repo gains dependencies or boot-time services, update those fields and rebuild the environment.
- **Secrets:** Never commit API keys or signing credentials. Use Cloud Agent / team secrets for anything sensitive.

## When adding a Flutter app

1. Scaffold or add the app under this repo (e.g. `flutter create` at repo root or in a subdirectory — keep paths consistent with `.cursor` scripts).
2. Set `install` in `.cursor/environment.json` to an idempotent command (e.g. `flutter pub get`) after the app exists.
3. Document primary dev commands here (`flutter run`, targets, flavors) once they exist.

## References

- Environment schema: https://cursor.com/schemas/environment.schema.json
- Flutter macOS releases metadata: https://storage.googleapis.com/flutter_infra_release/releases/releases_macos.json