# Zendroid AVD GApps

Zendroid AVD GApps is an independently maintained Google Apps (GApps) integration package for Project Zendroid, based on Google Apps from the Android Virtual Device (AVD) system image.

It is designed for **Android 16 (API 36) on x86_64**, with a focus on integrating Google services and selected Pixel features into Zendroid and Celadon-based Android builds.

## Features

- Google Play services, Google Play Store and Google Services Framework.
- Google apps including Chrome, Gmail, Maps, Photos and YouTube.
- Optional Pixel Launcher and Android System Intelligence integration.
- Presigned APK integration, privileged permission allowlists and resource overlays for integration into the Android source tree.
- SHA-256 verification of all 34 prebuilt APKs during extraction.

## Installation

This package is intended for ROM developers building Android from source. It is not a recovery-flashable GApps package.

**Requirements:** an Android 16 x86_64 source tree, Git, Bash and Python 3.

### 1. Clone the repository

From the root of your Android source tree:

```bash
mkdir -p vendor/google
git clone https://github.com/SamsungBest/zendroid-avd-gapps.git vendor/google/gapps
cd vendor/google/gapps
```

### 2. Download the GApps archive

Download `zendroid-avd-gapps-api36-x86_64.tar.gz` from the [Releases](https://github.com/SamsungBest/zendroid-avd-gapps/releases) page.

Place the archive in `vendor/google/gapps/`, alongside `extract-gapps.sh` and `SHA256SUMS`. Use the archive matching your repository revision.

### 3. Extract the GApps package

```bash
bash extract-gapps.sh
```

The script verifies the APKs against `SHA256SUMS` and extracts them into the `prebuilts/` directory.

If a release provides split archive parts instead, download all of them into the same directory and run the same command. Do not keep both the full archive and its split parts.

### 4. Integrate with your Android build

If your product configuration does not already include GApps, add the following to its product makefile:

```makefile
$(call inherit-product, vendor/google/gapps/gapps.mk)
```

To enable Pixel Launcher and its associated features, also add:

```makefile
$(call inherit-product, vendor/google/gapps/pixel_launcher.mk)
```

Build your Android image using your usual build process. Other AOSP-derived projects may require additional product-specific adjustments.

## Compatibility and Disclaimer

This package is developed primarily for Zendroid on Android 16 x86_64. Compatibility with other Android versions, architectures and ROMs is not guaranteed.

This is an unofficial project and is not affiliated with or endorsed by Google. Google Apps and other proprietary Google components belong to their respective rights holders.
