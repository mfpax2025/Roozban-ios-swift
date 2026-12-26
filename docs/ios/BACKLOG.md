# iOS backlog

Decisions recorded during setup, and differences between `docs/ios/TECHNICAL-iOS.md` (or the Android
rules it ports) and the code or device behaviour. One row per item.

| Found in | Spec says | Code / device does | File(s) | Status |
|---|---|---|---|---|
| iOS-01 | Tests: Swift Testing, fallback XCTest | Swift Testing works on Windows (Swift 6.4.4): `import Testing`, `@Suite`/`@Test`/`#expect` run under `swift test` → **use Swift Testing** | `Packages/RoozbanKit/Tests/**` | Decided in iOS-01 |
| iOS-01 | Features use `@Observable`, fallback per TECHNICAL §5 | `import Observation` + `@Observable @MainActor final class` builds on Windows and `withObservationTracking` fires → **use `@Observable` in RoozbanFeatures; no fallback** | `Sources/RoozbanFeatures/RoozbanFeatures.swift`, `Tests/RoozbanFeaturesTests` | Decided in iOS-01 |
| iOS-01 | Windows: `swift build`, `swift test` (§3, needs VS Build Tools) | No admin rights on the dev PC: MSVC 14.52 + Windows SDK 10.0.28000 installed portable (`portable-msvc.py`) under `D:\dev\portable-msvc`, Swift module maps copied in, user env vars set. Swift 6.4's default build engine ignores those env vars → use `swift build --build-system native` / `swift test --build-system native` | `README.md` | Decided in iOS-01 |
| iOS-01 | `Package.swift` swift-tools-version 6.x | `// swift-tools-version: 6.2` (needed for `.iOS(.v26)`); language mode 6 | `Packages/RoozbanKit/Package.swift` | Decided in iOS-01 |
| iOS-01 | Copy `docs/android/fonts/*.ttf` → `App/Resources/Fonts/`; `UIAppFonts` lists `Vazirmatn-*.ttf` | Android files are `vazirmatn_<weight>.ttf`; copied renamed to `Vazirmatn-Light/Regular/Medium/SemiBold/Bold.ttf` to match `UIAppFonts` | `App/Resources/Fonts/` | Decided in iOS-01 |
| iOS-01 | `project.yml` keys finalised against the runner's XcodeGen (§15) | Written per §15; no CI exists before iOS-02, so keys are verified on the first CI run | `project.yml` | Open → iOS-02 |
