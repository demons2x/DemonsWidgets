# DemonsWidgets — WeatherWidgets Update Distribution

Repository: https://github.com/demons2x/DemonsWidgets

## Release endpoints

- Latest release API: https://api.github.com/repos/demons2x/DemonsWidgets/releases/latest
- Latest APK: https://github.com/demons2x/DemonsWidgets/releases/latest/download/WeatherWidgets.apk
- Per-release metadata asset: `update.json`

## Setup

1. Upload all files and folders from this package to the repository's `main` branch, preserving paths.
2. Commit the files.
3. Create a GitHub Release with tag `v1.0.0` (or another `v*` tag).
4. The workflow publishes `release/WeatherWidgets.apk` and generated `release/update.json` as release assets.

The workflow is in `.github/workflows/release.yml` and requires repository Actions write permission (provided by `permissions: contents: write`).

## Metadata

`update.json` contains `tag_name`, `version`, `name`, `apk`, `download_url`, `sha256`, and `size`.

## Android update compatibility

The APK must have the same application ID, the same signing certificate as the installed app, and an acceptable higher version code to install as an in-place update. Never upload a keystore or signing password to this public repository.

**Important:** This repository only hosts releases. It does not modify the installed APK's update-check URL or prove that its OTA parser understands this `update.json` format. The uploaded APK currently contains a hard-coded endpoint for `vietng228/weather`; a rebuilt APK is required to change that endpoint safely.
