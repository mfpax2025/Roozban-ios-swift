---
name: "roozban-ios"
description: Rules and workflow for building روزبان for iPhone — a native Swift 6 / SwiftUI (iOS 26+) port of the offline Persian (Solar Hijri) reminder and payment app Day-Guardian (Android 1.6.2), coded entirely on Windows with Swift packages tested locally and the app compiled by a GitHub Actions macOS runner. Use for every session that adds, changes, tests or reviews code in this repository — it defines the one-phase-per-session loop, the module boundaries, the rules that must never be broken (offline, no third-party deps, Jalali math, AlarmKit plan, RTL, Persian text, phase size), where the Android reference docs are, and what "Done" means.
---

# Working on روزبان for iPhone (Swift)

You are implementing **one phase** per session, on **Windows**.

| Read for | File |
|---|---|
| What the iOS app is (wins over Android docs) | `docs/ios/TECHNICAL-iOS.md` |
| The phase you are on | `docs/ios/PLAN-iOS.md` (first row not `done`) |
| Android rules, fixed tables | `docs/android/ANDROID-HANDBOOK.md` → the TECHNICAL sections the port map names |
| Screens | Android boards in `docs/android/**/design/` + all corrections files |
| Texts | `docs/android/strings/values*/strings.xml` (via `roozban-tools strings`), `docs/ios/strings-ios.json` |
| Device workflow | `docs/ios/DEBUG-WORKFLOW.md` |
| Spec/code differences | `docs/ios/BACKLOG.md` |

---

## The loop, every session

1. Read the plan; find the first phase not `done`. If the prompt names another phase, stop and ask.
2. Read the TECHNICAL-iOS and Android sections the phase names; UI phases: open the named PNGs first.
3. Read every existing file the phase touches.
4. Implement only that phase.
5. Run in `Packages/RoozbanKit`: `swift build` and `swift test` — green.
6. If the phase touched `App/`, `project.yml` or the workflow: commit, `git push origin main`, then
   `gh run watch --exit-status` until the CI run finishes. Red → read `gh run view --log-failed`, fix,
   push again (counts as the same phase).
7. Report, as the last thing you say, exactly one of:

   ```
   Done: Phase iOS-NN — <title>
   Files: <path (lines)>, …
   Production LOC this phase: <n> / 200
   Checks: swift build OK · swift test <n> passed · CI <green run URL | not needed>
   Design: <PNG names>; differences: <none | list>          (UI phases only)
   On device later: <I-xx items this phase affects, or "none">
   Next: Phase iOS-NN — <title>
   Next session: /compact      (or /clear — from the plan's After column)
   ```

   ```
   ERROR: Phase iOS-NN — <title>
   What failed: <test / command / CI step and message>
   What I tried: <…>
   What I need: nothing — retrying next session / OR: a decision on <question>
   ```

   Never report Done with a failing, skipped or unwritten test, a red or missing CI run (when
   needed), or a `TODO`.
8. Commit `Phase iOS-NN — <title>` (local commit always; push only as in step 6 or at gates).
   **Never force-push. Never push anywhere but the user's `origin`.**
9. Set the phase's Status in `docs/ios/PLAN-iOS.md` to `done` (include it in the commit).

At a **gate**: print the gate checklist and stop until the user writes `Gate X passed.`

---

## Hard rules

### Platform and scope
1. **Windows only.** Do not ask for a Mac; CI is the compiler for `App/`.
2. **Module boundaries** (TECHNICAL §5): `RoozbanCore`, `RoozbanData`, `RoozbanFeatures` import only
   `Foundation` (+ `CSQLite` in Data, `Observation` in Features). SwiftUI, UIKit, AlarmKit,
   UserNotifications, Photos, PhotosUI, AVFoundation, ImageIO, AppIntents, Combine, os → `App/` only.
3. **No third-party Swift packages.** SQLite is the vendored `CSQLite` target.
4. **Offline:** no `URLSession`, `Network`, sockets, WebKit, analytics, crash reporting, ads, remote
   fonts or downloads in app code.
5. **No release work:** no distribution signing, TestFlight, App Store, production bundle id, secrets.
   Never commit `DEVELOPMENT_TEAM` or a team id.
6. Never commit `*.xcodeproj`, `*.xcworkspace`, `DerivedData`, `.build/`.
7. **A phase adds/changes ≤ 200 lines of production Swift** (tests, generated xcstrings, assets,
   vendored SQLite excluded). **Every file ≤ 200 lines.** Report the number.

### Correctness
8. Time only through `Clock`; no `Date()` outside `SystemClock`. No `Calendar(.persian)`,
   `DateFormatter` or `NumberFormatter` for Jalali dates, digits or amounts — use `RoozbanCore.Format`.
9. **Android fixed test tables are truth** (TECHNICAL §6). Never change a test to fit code.
10. Amounts `Int64` Toman; ledger + photo moves in one `Transaction`; PAID rows never deleted;
    received checks never expenses; overdue by local epoch day.
11. **Schema** per version identical in shape and enum strings to Android v1…v6; migrations only
    additive and tested; never drop user data.
12. Alarms only through `AlarmPlan` → `AlarmKitScheduler.sync`; notices only through
    `NotificationPlan` → `NotificationScheduler.sync`. Every write that changes reminders, payments or
    settings calls `sync()`. Never > 48 alarms or > 60 notifications.
13. **Catch-up** runs on every app activation and inside every alarm intent, before anything else.
14. **There is no AlarmKit entitlement.** Only `NSAlarmKitUsageDescription` in Info.plist. Never add a
    `com.apple.developer.alarmkit` (or similar invented) entitlement.
15. Pickers/camera are presented by screen-level views; the target owner id lives in screen state.
16. List identities `"<kind>:<id>"`; never parse ids from them.
17. `MAX_PHOTOS = 10` is the only photo limit; photos always re-encoded without metadata.

### UI and text
18. Colors, fonts, spacing, motion only from `App/Sources/Theme`. No literal colors or sizes in screens.
19. Every visible string through `LocalizedText`/`L10n`, present in fa **and** en (Android strings or
    `strings-ios.json`); regenerate with `roozban-tools strings`, never hand-edit the xcstrings.
    Persian copied, never retyped (ی U+06CC, ک U+06A9, ZWNJ).
20. Leading/trailing only (never left/right); check RTL and LTR, light and dark in the design review.
21. The name is always «روزبان»; in English text `\u{2068}روزبان\u{2069}`.
22. Respect Reduce Motion.

---

## Traps specific to this project

- **Windows Foundation** is swift-corelibs: avoid Apple-only Foundation API in packages
  (`NSRegularExpression` is fine; `AttributedString` formatting styles, `Measurement` formatting,
  `os.Logger`, `ProcessInfo.thermalState` are not). If unsure, `swift build` on Windows tells you.
- **`Observation` on Windows** is verified in iOS-01; follow the recorded choice in BACKLOG.
- **Swift Testing vs XCTest:** use what iOS-01 recorded as working on Windows.
- **Line endings:** `.gitattributes` forces LF; never convert files to CRLF.
- **Paths:** tools use `FileManager`/`URL`, never hard-coded `\` or `/` separators.
- **AlarmKit:** alarms are one-shot `.fixed` dates; our recurrence (Jalali months, last day) is computed
  by `AlarmPlan`, never by AlarmKit's weekly schedules. Deterministic UUIDs from keys.
- **CI minutes:** do not trigger CI for docs-only changes (`paths-ignore`); do not loop pushes —
  after two red runs with the same error, stop with ERROR.
- **XcodeGen keys** change between versions — check the runner's XcodeGen version in the CI log.
- **ی/ک vs ي/ك**, ZWNJ in «پیش‌رو», «یک‌بار», «پنج‌شنبه», «سه‌شنبه», «می‌شود».

---

## Definition of done, per phase

- [ ] Only this phase's work; ≤ 200 production lines; every file ≤ 200 lines.
- [ ] `swift build` + `swift test` green on Windows; CI green when App/project/workflow changed.
- [ ] New logic has a test that would fail without it; fixed tables untouched.
- [ ] Module boundaries respected; no networking, no third-party package, no team id committed.
- [ ] Strings in fa + en; no literal colors/left-right in screens.
- [ ] PLAN status updated; commit; Done block with "On device later" and "Next session".
