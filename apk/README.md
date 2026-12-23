# APK Release Artifacts

This folder contains release build artifacts for Applya when they are generated.

## Expected files

- pplya-1.0.0.apk — Android release APK (generated via lutter build apk --release)
- pplya-1.0.0.aab — Android App Bundle (generated via lutter build appbundle --release)

## Notes

- APK/AAB files are not committed unless explicitly approved.
- Build and copy commands should be run from Source-Code/:

`ash
flutter build apk --release
flutter build appbundle --release
`

- Actual generated file sizes should be reported after build.
