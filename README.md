# روزبان for iPhone (Swift)

Native Swift 6 / SwiftUI (iOS 26+) port of the Android app Day-Guardian 1.6.2.
All code is written on Windows; the app target is compiled by GitHub Actions on macOS.

- Specification: `docs/ios/TECHNICAL-iOS.md`
- Plan: `docs/ios/PLAN-iOS.md`
- Device workflow: `docs/ios/DEBUG-WORKFLOW.md`
- Decisions and differences: `docs/ios/BACKLOG.md`

## Windows commands

Run from `Packages/RoozbanKit`:

```powershell
swift build --build-system native
swift test  --build-system native
swift run   --build-system native roozban-tools help
```

`--build-system native` is needed when the Windows SDK is a portable (no-admin) copy found through
environment variables; see BACKLOG. With a regular Visual Studio Build Tools install, plain
`swift build` / `swift test` work too.

## Windows toolchain without admin rights

1. Swift toolchain (per-user install).
2. MSVC headers/libraries + Windows SDK downloaded with `portable-msvc.py` into a user folder.
3. Copy the Swift module maps into that SDK copy (`Windows.sdk\usr\share`):
   `ucrt.modulemap` → `Include\<ver>\ucrt\module.modulemap`,
   `winsdk_um.modulemap` → `Include\<ver>\um\module.modulemap`,
   `winsdk_shared.modulemap` → `Include\<ver>\shared\module.modulemap`,
   `vcruntime.modulemap` + `vcruntime.apinotes` → `VC\Tools\MSVC\<ver>\include\`.
4. User environment variables: `INCLUDE`, `LIB`, `UniversalCRTSdkDir`, `UCRTVersion`,
   `WindowsSdkDir`, `WindowsSDKVersion`, `VCToolsInstallDir`, `VCToolsVersion`.

## App (on a Mac / CI)

```sh
xcodegen generate
xcodebuild -project Roozban.xcodeproj -scheme Roozban -destination 'generic/platform=iOS Simulator' build
```

Never commit `*.xcodeproj`, `DEVELOPMENT_TEAM`, or signing material.
