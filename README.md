# Sodium — Chromium for Lollipop (unofficial)

Android 5.1–7.0 向け Chromium 162 非公式移植 / Unofficial port of a Chromium 162 snapshot to Android 5.1–7.0.

> **Disclaimer / 注意**: This is an unofficial, experimental modification. It is **not affiliated with or endorsed by Google**. Chrome and Chromium are trademarks of Google LLC. APK builds are published on the [Releases](https://github.com/bu3mod/Sodium/releases) page, built by GitHub Actions from an official Chromium snapshot with the patches in this repository. The app inside the APK still identifies itself as Chromium; Sodium is the name of this unofficial port.
> 本リポジトリは非公式・実験的な改造です。Googleとは無関係で、承認も受けていません。APKは[Releases](https://github.com/bu3mod/Sodium/releases)で配布しています。GitHub Actionsが公式Chromiumスナップショットに本リポジトリのパッチを適用してビルドしたものです。APK内のアプリ表示はChromiumのままで、Sodiumはこの非公式移植の名前です。

## What this is / 概要

APK-level modification (no Chromium source build) of the official Chromium snapshot
`162.0.8240.0` (arm, snapshot revision 1782418, package `org.chromium.chrome`) so it
installs and runs on Android 5.1 (API 22):

- `minSdkVersion` lowered to 22, dex converted to dex035 for the old ART
- Java API shims for APIs missing on API 22 (`java.time`, `Base64`, `Optional`,
  WindowInsets, network callbacks, `MediaSession` constructor, IME threading, …)
- Native `libshim.so`: `ASharedMemory` via `/dev/ashmem`, `posix_spawn` via fork+exec,
  GLES2 capability spoofing for Mali-400, GPU null-vtable guard for Adreno 304
- Binary patches to `libchrome.so` (ANGLE/GLES2 acceptance, dlopen interposition)
- Baked flags: `--disable-features=PartitionAllocAndroidFastTls`,
  `--renderer-process-limit=3`, `--disable-site-isolation-trials`,
  `--enable-low-end-device-mode` (comfortable on ~1 GB RAM devices)
- Theme `?attr` color-selector fix (API 22 falls back to pure red otherwise)

Chromium's own UI is used as-is (omnibox, tabs, NTP, settings, Japanese localization).

## Verified devices / 動作確認端末

- Samsung Galaxy Note II LTE (GT-N7105), CM12.1 / Android 5.1.1, Mali-400 GLES2, 1.8 GB RAM
  — NTP, Wikipedia, example.com, YouTube playback, IME input in web pages verified.
- Sharp SH-01J (docomo), stock Android 5.1.1, Adreno 304 GLES3, ~920 MB RAM
  — total PSS 149–283 MB in normal use; YouTube 184 s stable after GPU guard.

Android 6.0 / 7.0 devices are **not yet verified** (planned).

## Limitations / 制限

- No Google sign-in/sync, Discover, Translate, or other Google-service features
  (this is Chromium, not Chrome).
- Dark-mode color selectors are unpatched; cards may render red in dark mode.
- On SH-01J the NTP/toolbar top area can render white/blank (undiagnosed).
- The Adreno GPU guard skips a call through a null function pointer whose identity
  is unknown; no visual defect seen in testing, long/fullscreen playback unverified.
- arm / armeabi-v7a only. No arm64 build yet.
- Snapshot builds are not security-supported; use at your own risk.

## Build / ビルド

GitHub Actions: run the **Build APK** workflow (`.github/workflows/build.yml`,
manual dispatch or push to `main`). It downloads the pinned official snapshot,
applies the patches, and uploads the resulting APK as a workflow **artifact**
(for the builder's own use; not a release).

Locally:

```sh
# prerequisites: JDK 17, python3, clang+lld, patchelf, Android build-tools
# (zipalign/apksigner/aapt2), apktool 2.11.1 jar
APKTOOL_JAR=/path/to/apktool.jar BUILD_TOOLS=/path/to/build-tools ./ci/build.sh
```

`ci/build.sh` downloads the pinned snapshot
(`https://commondatastorage.googleapis.com/chromium-browser-snapshots/Android/1782418/chrome-android.zip`,
SHA-256 checked), decompiles `ChromePublic.apk`, applies the transformation
scripts in `tools/`, injects the shims in `shim-smali/` + `stubs-smali/`,
builds `libshim.so` from `native-shim/`, repacks, zipaligns and signs with an
**ephemeral debug key generated during the build**. Because the signing key is
regenerated every build, the APK cannot overwrite-install over a build signed
with a different key — uninstall first when switching keys.

## Layout / 構成

- `shim-src/`, `shim-stubs/` — Java shim sources
- `shim-smali/` — final shim smali injected into the APK (incl. generated `Shim2`)
- `stubs-smali/` — generated Android API stub classes (smali)
- `native-shim/` — `libshim.so` C sources
- `tools/` — patch/transformation scripts
- `data/` — measured inputs (missing-API lists, theme color values)
- `ci/build.sh`, `.github/workflows/build.yml` — CI build

## License

BSD 3-Clause. See `LICENSE` and `THIRD_PARTY_NOTICES.md`.
