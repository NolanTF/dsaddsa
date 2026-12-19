# NolanDash17 — GitHub Actions APK build

This repository contains the decompiled APK project and a GitHub Actions workflow
that rebuilds it with Apktool, signs the result with a temporary CI key, and uploads
the APK as a workflow artifact.

## Build it on GitHub

1. Create a new GitHub repository.
2. Extract this ZIP on your PC.
3. Upload **the contents** of the extracted folder to the repository (not the ZIP
   file itself). Make sure `.github/workflows/build.yml` is included.
4. Open the repository's **Actions** tab.
5. Select **Build NolanDash APK**, then **Run workflow** (or push a commit).
6. Open the completed run and download the `NolanDash17-APK` artifact.

## Important notes

- The project targets Android API 37 and keeps its original minimum SDK value.
- This is an APK-level rebuild, not a full engine port. The original 32-bit ARM
  native library is preserved; it is not converted to 64-bit.
- A successful build does not guarantee the old game will run correctly on Android 17.
- GitHub creates a temporary signing key on every build. The resulting APK will
  not update/replace an installation signed with a different key. Uninstall the
  old copy first, or use your own persistent signing key if you need upgrade installs.
