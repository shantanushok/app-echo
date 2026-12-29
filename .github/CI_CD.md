# Echo App CI/CD Guide

This repository (`app-echo`) uses three separate GitHub Actions workflows so Flutter tests, Desktop (Windows) builds, and Android builds stay decoupled and releases never publish automatically.

## Workflows

| Workflow | File | Triggers | What it does |
|---|---|---|---|
| **CI** | [`.github/workflows/ci.yml`](workflows/ci.yml) | Push to `main`, any PR, manual | Runs `flutter pub get`, `flutter analyze`, and `flutter test`. |
| **Desktop (Windows) Build & Release** | [`.github/workflows/desktop.yml`](workflows/desktop.yml) | Push to `main`/PR (excluding docs), manual | Runs Flutter tests on Windows, builds `echo.exe` (`flutter build windows --release`), packages a standalone Windows installer (`echo-desktop-windows-x64-setup*.exe`), portable `.zip`, and `SHA256SUMS.txt`. |
| **Android Build & Release** | [`.github/workflows/android.yml`](workflows/android.yml) | Push to `main`/PR (excluding docs), manual | Runs Flutter tests, builds release APK and/or AAB (`flutter build apk --release`, `flutter build appbundle --release`), packages artifacts + `SHA256SUMS.txt`. |

## Requiring Manual Approval for Releases

Both release jobs are protected by two layers:

1. **Manual trigger only (`workflow_dispatch` + `create_release: true`):** Pushes and pull requests only build and upload workflow artifacts; they never create a GitHub Release.
2. **GitHub Environment approval gates (`release-desktop` and `release-android`):**
   To enforce a human approval click before any release is published:
   1. Open your GitHub repository **Settings → Environments**.
   2. Create two environments named **`release-desktop`** and **`release-android`**.
   3. Enable **Required reviewers** on each environment and add yourself / maintainers.
   4. (Optional) Under **Deployment branches and tags**, restrict deployments to `main`.

Once configured, triggering a release pauses after the `build` job until an authorized reviewer clicks **Review deployments → Approve and deploy** in the Actions run.

## How to Cut a Release

### Desktop (Windows)
1. Go to **Actions → Desktop (Windows) Build & Release → Run workflow**.
2. Set **`create_release`** to **`true`**.
3. Enter **`release_tag`** (e.g. `desktop-v0.1.0`).
4. Optionally set `release_name`, `release_notes` (prepended above GitHub's auto-generated changelog), `prerelease`, `build_name`, or `build_number`.
5. Wait for the `build` job to pass, then approve **`release-desktop`** when prompted.

### Android
1. Go to **Actions → Android Build & Release → Run workflow**.
2. Set **`create_release`** to **`true`**.
3. Enter **`release_tag`** (e.g. `android-v0.1.0`).
4. Choose **`artifact_type`** (`both`, `apk`, or `aab`) and optional `release_name`, `release_notes`, `prerelease`, `build_name`, or `build_number`.
5. Wait for the `build` job to pass, then approve **`release-android`** when prompted.

## Optional Android Release Signing

By default (if no keystore secrets are configured), [`android/app/build.gradle.kts`](../android/app/build.gradle.kts) falls back to debug signing so CI builds still succeed.

For Play Store / production-signed Android releases, add these **Repository secrets** (Settings → Secrets and variables → Actions):

- `ANDROID_KEYSTORE_BASE64`: Base64-encoded `.jks` / `.keystore` file (`base64 -w 0 upload-keystore.jks`)
- `ANDROID_KEYSTORE_PASSWORD`: Keystore password
- `ANDROID_KEY_ALIAS`: Key alias
- `ANDROID_KEY_PASSWORD`: Key password
