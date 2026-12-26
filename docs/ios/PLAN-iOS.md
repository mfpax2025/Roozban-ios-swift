# روزبان for iPhone (Swift) — Implementation Plan, iOS 1.0.0 → 1.6.2 (debug)

44 phases in 8 groups. All coding on **Windows**; `App/` compiled by **GitHub Actions (macOS)**.
Every phase runs in a **new session**. Each milestone ends with a **gate** (Windows checks + CI);
device checks (I-xx) are done later on a Mac — `docs/ios/DEBUG-WORKFLOW.md`.

`docs/ios/TECHNICAL-iOS.md` = what to build · `.claude/skills/roozban-ios/SKILL.md` = how to work ·
`docs/android/` = Android rules, tables, boards, strings, fonts (read-only) · `docs/ios/BACKLOG.md`.

---

## Before you start (for you, once)

1. **Windows tools** (TECHNICAL-iOS §3): Visual Studio Build Tools (C++ + Windows SDK), Swift
   (`winget install --id Swift.Toolchain -e --source winget`), Git, GitHub CLI
   (`winget install GitHub.cli` → `gh auth login`), Claude Code. Check: `swift --version`, `gh --version`.
2. Git settings: `git config --global core.autocrlf false` · `git config --global core.longpaths true`.
3. Create the folder `C:\dev\roozban-ios-swift`, then `git init` and `git branch -M main` in it.
4. **Android references** into it: Android `docs\` → `docs\android\` (incl. `ANDROID-HANDBOOK.md`);
   `app\src\main\res\values\strings.xml` → `docs\android\strings\values\strings.xml`;
   `values-en\strings.xml` → `docs\android\strings\values-en\strings.xml`;
   `app\src\main\res\font\*.ttf` → `docs\android\fonts\`.
5. Unzip the iOS Swift bundle into the root (`CLAUDE.md`, `.claude\`, `docs\ios\`).
6. GitHub: `gh repo create roozban-ios-swift --private --source . --remote origin` (public saves macOS
   CI minutes — your choice). First commit and push:
   `git add -A` → `git commit -m "Docs: iOS Swift specification, plan, Android references"` → `git push -u origin main`.

## How each phase runs

New session in the repo → `/model opus` or `/model sonnet` → paste the **Prompt** → wait for `Done:` /
`ERROR:` → do what the last line says (`/compact` or `/clear` = **After** column) → next phase.
Phases that change `App/` push and wait for CI themselves. At a gate: do the checks, `/clear`, send
`Gate X passed.` + the next prompt. `ERROR:` → read "What I need"; if nothing, `/clear` and rerun;
twice failed on Sonnet → once on Opus.

Every phase ≤ 200 production lines; `swift build` + `swift test` green (+ CI when App changed).
18 Opus · 26 Sonnet.

---

## Status

| # | Phase | Group | Model | After | Status |
|---|---|---|---|---|---|
| iOS-01 | Repository scaffold | S | Opus | `/clear` | done |
| iOS-02 | CI workflow (macOS compile) | S | Opus | `/clear` | todo |
| iOS-03 | Vendored SQLite & database wrapper | S | Opus | `/clear` | todo |
| — | **Gate S — Setup** | | | `/clear` | todo |
| iOS-04 | Jalali engine | 1.0 | Opus | `/clear` | todo |
| iOS-05 | Clock, zone, digits, Jalali text | 1.0 | Sonnet | `/clear` | todo |
| iOS-06 | Model, NextOccurrence, Occurrences | 1.0 | Opus | `/clear` | todo |
| iOS-07 | Schema v1, migrations, reminder repo, settings | 1.0 | Opus | `/clear` | todo |
| iOS-08 | Reminder use cases & catch-up | 1.0 | Opus | `/compact` | todo |
| iOS-09 | Alarm plan & notification plan | 1.0 | Opus | `/clear` | todo |
| iOS-10 | Strings tool & L10n | 1.0 | Sonnet | `/clear` | todo |
| iOS-11 | App shell, theme, fonts, environment | 1.0 | Sonnet | `/clear` | todo |
| iOS-12 | AlarmKit, intents, notifications, activation | 1.0 | Opus | `/clear` | todo |
| iOS-13 | Onboarding (step by step) | 1.0 | Sonnet | `/clear` | todo |
| iOS-14 | Home view model | 1.0 | Sonnet | `/compact` | todo |
| iOS-15 | Home screen & cards | 1.0 | Sonnet | `/clear` | todo |
| iOS-16 | Jalali date picker & 24-hour time picker | 1.0 | Sonnet | `/clear` | todo |
| iOS-17 | Editor view model | 1.0 | Sonnet | `/compact` | todo |
| iOS-18 | Editor screen | 1.0 | Sonnet | `/clear` | todo |
| iOS-19 | In-app alarm screen & snooze sheet | 1.0 | Sonnet | `/clear` | todo |
| iOS-20 | Settings, What's new, iOS 1.0.0 | 1.0 | Sonnet | `/clear` | todo |
| — | **Gate 1.0** | | | `/clear` | todo |
| iOS-21 | Amounts, finance model, schema v2, payments repo | 1.1 | Opus | `/clear` | todo |
| iOS-22 | Ledger use cases & financial catch-up | 1.1 | Opus | `/clear` | todo |
| iOS-23 | Month summary, day-before notices | 1.1 | Opus | `/clear` | todo |
| iOS-24 | Archive report & share text | 1.1 | Sonnet | `/clear` | todo |
| iOS-25 | Home 1.1: financial cards, overdue, summary card | 1.1 | Sonnet | `/clear` | todo |
| iOS-26 | Editor financial section & validation | 1.1 | Opus | `/clear` | todo |
| iOS-27 | Summary screen & archive screen | 1.1 | Sonnet | `/clear` | todo |
| iOS-28 | Paid on the alarm screen, iOS 1.1.0 | 1.1 | Sonnet | `/clear` | todo |
| — | **Gate 1.1** | | | `/clear` | todo |
| iOS-29 | Snooze up to 24 h & entry points | 1.2 | Sonnet | `/clear` | todo |
| iOS-30 | Schema v3, attachments, ownership, payability | 1.2 | Opus | `/compact` | todo |
| iOS-31 | Photo platform (picker, camera, importer, saver) | 1.2 | Opus | `/clear` | todo |
| iOS-32 | Photos section, viewer, payment detail | 1.2 | Sonnet | `/clear` | todo |
| iOS-33 | Editor 1.2, Persian first, name, icon, iOS 1.2.0 | 1.2 | Sonnet | `/clear` | todo |
| — | **Gate 1.2** | | | `/clear` | todo |
| iOS-34 | Schema v4 snapshots, orphans, unmark rules, iOS 1.3.0 | 1.3 | Opus | `/clear` | todo |
| — | **Gate 1.3** | | | `/clear` | todo |
| iOS-35 | Schema v5, silent reminders, last day, sound rule | 1.4 | Opus | `/clear` | todo |
| iOS-36 | Archive tabs, row menu, receipts from the menu | 1.4 | Sonnet | `/compact` | todo |
| iOS-37 | Payment detail menu, re-check, Settings 1.4 | 1.4 | Sonnet | `/clear` | todo |
| iOS-38 | Reminder sound picker, iOS 1.4.0 | 1.4 | Sonnet | `/clear` | todo |
| — | **Gate 1.4** | | | `/clear` | todo |
| iOS-39 | Motion tokens, Paid button, Reduce Motion | 1.5 | Sonnet | `/compact` | todo |
| iOS-40 | Chime, haptics, icon B, iOS 1.5.0 | 1.5 | Sonnet | `/clear` | todo |
| — | **Gate 1.5** | | | `/clear` | todo |
| iOS-41 | Schema v6, installment completion | 1.6 | Opus | `/clear` | todo |
| iOS-42 | Finished-loan dialog, card and flows | 1.6 | Sonnet | `/clear` | todo |
| iOS-43 | Home month pager | 1.6 | Sonnet | `/clear` | todo |
| iOS-44 | iOS 1.6.2 parity release (debug) | 1.6 | Sonnet | `/clear` | todo |
| — | **Gate 1.6.2 — Parity** | | | — | todo |

---

# Group S — Setup

## iOS-01 — Repository scaffold · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §2–§5, §15; SKILL.
**Build:** `Packages/RoozbanKit/Package.swift` (targets `CSQLite` placeholder, `RoozbanCore`,
`RoozbanData`, `RoozbanFeatures`, executable `RoozbanTools` = `roozban-tools`, three test targets);
a trivial type + test in each library; **verify on Windows**: `swift build`, `swift test` with Swift
Testing (fallback XCTest), and that `import Observation` + `@Observable` builds (fallback per
TECHNICAL §5) — record both results in `docs/ios/BACKLOG.md` (Status `Decided in iOS-01`);
`project.yml` per §15; `App/Sources/RoozbanApp.swift` (placeholder view «روزبان»);
`App/Resources/` folders; copy `docs/ios/assets/sounds/*` → `App/Resources/Sounds/`,
`docs/android/fonts/*.ttf` → `App/Resources/Fonts/`; `.gitattributes` (`* text=auto eol=lf`, binary
types), `.gitignore` (`.build/`, `*.xcodeproj`, `*.xcworkspace`, `DerivedData/`, `.swiftpm/`),
`CHANGELOG.md`, `README.md` (Windows commands).
**Tests:** placeholder tests green on Windows.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-01 — Repository scaffold from docs/ios/PLAN-iOS.md.
Verify Swift Testing and Observation on Windows and record the results in BACKLOG. No third-party
packages. Do not push yet (CI arrives in iOS-02). End with the Done block and "Next session: /clear".
```

## iOS-02 — CI workflow (macOS compile) · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §16; DEBUG-WORKFLOW §1.
**Build:** `.github/workflows/ios-ci.yml` (jobs `packages-macos`, `app-compile`; optional manual
`packages-windows`; `concurrency`; `paths-ignore: ['docs/**', '**/*.md']`; newest Xcode ≥ 26 selected
and printed; XcodeGen installed and version printed; unsigned device build). Push and watch with `gh`;
fix until green. Add the CI badge and commands to README.
**Tests:** CI run green (both jobs).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-02 — CI workflow from docs/ios/PLAN-iOS.md.
Unsigned build only, no secrets. Push, watch with gh, fix until both jobs are green; report the run
URL and the Xcode/XcodeGen versions the runner used. End with the Done block and "Next session: /clear".
```

## iOS-03 — Vendored SQLite & database wrapper · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §7.
**Build:** download the current SQLite **amalgamation** from sqlite.org into
`Sources/CSQLite/` (`sqlite3.c`, `include/sqlite3.h`, module map if needed; compile flags
`SQLITE_THREADSAFE=1`, `SQLITE_OMIT_LOAD_EXTENSION`); record the version in BACKLOG/README;
`RoozbanData/SQLite`: `Database` (open/close, exec, prepared statements, bind Int64/String/nil,
step/rows, `transaction`, `userVersion`), errors; `Transaction` port implementation.
**Tests:** open in a temp folder, create/insert/select, transaction rollback, `user_version`, Unicode
Persian text round trip — on Windows. Push (CI must stay green on macOS too).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-03 — Vendored SQLite & database wrapper from
docs/ios/PLAN-iOS.md. Same code must build on Windows and iOS. Persian text must round-trip.
Push and confirm CI green. End with the Done block and "Next session: /clear".
```

## Gate S — Setup

```
[ ] Windows: cd Packages\RoozbanKit → swift build → swift test → green
[ ] GitHub → Actions: latest run green (packages-macos, app-compile); Xcode ≥ 26 printed in the log
[ ] BACKLOG records: test framework, Observation result, SQLite version
[ ] git status clean; no .xcodeproj committed
Then: /clear
```

---

# Group 1.0 — iOS 1.0.0 (= Android 1.0)

## iOS-04 — Jalali engine · Opus · After: `/clear`

**Read:** Android v1.0 §5. **Build:** `RoozbanCore/Jalali` (`JalaliDate`, `fromEpochDay`,
`toEpochDay`, `isLeap`, `monthLength`, `dayOfWeek` Saturday = 0, `isValid`) — jalaali-js port,
integer division truncating toward zero.
**Tests:** §5.3 both ways, round trip 1300–1500, leap years 1395–1436, month lengths 1403/1405.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-04 — Jalali engine from docs/ios/PLAN-iOS.md.
Android v1.0 §5.3 is fixed truth; integer math only. End with the Done block and "Next session: /clear".
```

## iOS-05 — Clock, zone, digits, Jalali text · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §5 (time); Android v1.0 §12, v1.4 Y4.
**Build:** `Clock`, `SystemClock`, `FixedClock`; civil time helpers (epoch millis ↔ local date/time in a
`TimeZone`, DST gap forward); `Format/Digits`, `Format/JalaliText` (long/short date, time, relative day;
names passed in), version text with «٫».
**Tests:** Tehran/Istanbul/New York conversions, DST gap, formats fa + en, Esfand 30.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-05 from docs/ios/PLAN-iOS.md.
No DateFormatter/Calendar(.persian). End with the Done block and "Next session: /clear".
```

## iOS-06 — Model, NextOccurrence, Occurrences · Opus · After: `/clear`

**Read:** Android v1.0 §6.1–§6.4. **Build:** `Model` (Reminder 1.0 fields, Recurrence, WeekDay),
`Schedule/NextOccurrence`, `EffectiveTrigger`, `Occurrences.between`.
**Tests:** N01–N20, 2,000-case property test, DST gap, effective-trigger nil combinations.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-06 from docs/ios/PLAN-iOS.md.
N01–N20 are fixed truth; strictly after `after`; monthly clamp uses the candidate month.
End with the Done block and "Next session: /clear".
```

## iOS-07 — Schema v1, migrations, reminder repo, settings · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §7–§8; Android handbook §5.1 (v1 columns), §6.
**Build:** `Schema/V1` (SQL identical in shape to Android Room v1), `Migrations` runner
(`user_version`, ordered steps, transaction each), `SQLiteReminderRepository` (port in Core),
`SettingsStore` port + `UserDefaultsSettingsStore` + `InMemorySettingsStore` (1.0 keys).
**Tests:** create v1, CRUD, mask bits SAT…FRI, mapper round trips, settings defaults.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-07 from docs/ios/PLAN-iOS.md.
Schema v1 must match Android v1 column names, types and enum strings. End with the Done block and
"Next session: /clear".
```

## iOS-08 — Reminder use cases & catch-up · Opus · After: `/compact`

**Read:** Android v1.0 §6.4, §8.1 (1.0 snooze); TECHNICAL-iOS §9.6.
**Build:** `SaveReminder`, `SetEnabled`, `DeleteReminder`, `RestoreReminder`, `Snooze` (1.0: presets
5/10/15/30/60 + custom time with rollover), `Dismiss`, `CatchUp` (1.0 part: CU01, CU04, CU05),
`HandledAlarms` record; ports `AlarmScheduling`/`NotificationScheduling` with a `sync()` call after writes.
**Tests:** every Android v1.0 §6.4 row, CU01, CU04, CU05, snooze rollover.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-08 from docs/ios/PLAN-iOS.md.
Android v1.0 §6.4 rows and CU01/CU04/CU05 are fixed truth. Every write calls sync() through the port.
End with the Done block and "Next session: /compact".
```

## iOS-09 — Alarm plan & notification plan · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §9.2–§9.3. **Build:** `Plan/AlarmPlan` (window of 3 per reminder, cap 48,
deterministic name-based UUIDs from keys, sound name), `Plan/NotificationPlan` (missed notices; notice
slots prepared for 1.1; keep-alive), namespace UUID constant.
**Tests:** AP01, AP04, AP06–AP08 (AP02/AP03/AP05 arrive with finance in 1.1), NP02, NP04–NP06.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-09 from docs/ios/PLAN-iOS.md.
Pure Core only. Never more than 48 alarms or 60 notifications; identifiers deterministic.
End with the Done block and "Next session: /clear".
```

## iOS-10 — Strings tool & L10n · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §13. **Build:** `roozban-tools strings` (Android XML fa/en + `docs/ios/
strings-ios.json` → `App/Resources/Localizable.xcstrings`, source language fa, placeholder conversion,
escaping), `InfoPlist.xcstrings` (usage strings, display name), `LocalizedText`/`TextArg` in Features,
`L10n` resolver in App (language bundle lookup).
**Tests:** XML parsing (apostrophes, `\n`, `%1$s`), xcstrings JSON shape, missing-translation report.
Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-10 from docs/ios/PLAN-iOS.md.
Never hand-edit the generated xcstrings; Persian copied exactly. Push and confirm CI green.
End with the Done block and "Next session: /clear".
```

## iOS-11 — App shell, theme, fonts, environment · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §12–§13; Android v1.0 §11. **Design:** `docs/android/design/00-palette-typography.png`.
**Build:** `AppContainer` (database, repositories, settings, clock, schedulers as ports), `Theme`
(Palette light/dark, Vazirmatn type scale, shapes, spacing, motion tokens), root environment
(layoutDirection + locale from `language`, color scheme from `theme_mode`), placeholder Home with
«روزبان» and today's Jalali date. Push (CI).
**Tests:** palette/type token tests where pure; CI green.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-11 from docs/ios/PLAN-iOS.md.
All tokens from Android v1.0 §11; live language switch via environment. Push and confirm CI green.
End with the Done block and "Next session: /clear".
```

## iOS-12 — AlarmKit, intents, notifications, activation · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §9.4–§9.6, §10; SKILL rule 14.
**Build:** `AlarmKitScheduler` (sync by UUID, `AlarmConfiguration` `.fixed`, alert presentation,
metadata, sound `.named`), `StopAlarmIntent`, `OpenAlarmIntent` (App Intents), `NotificationScheduler`
(sync by identifier, `missed` category), authorization helpers, scene-phase activation: catch-up → sync;
`alarmUpdates` observation → present the alarm screen route. Info.plist usage keys. **No entitlement.**
**Tests:** pure parts (key ↔ UUID mapping, response routing table) on Windows; CI green.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-12 from docs/ios/PLAN-iOS.md.
AlarmKit needs only NSAlarmKitUsageDescription — never add an AlarmKit entitlement. Catch-up runs
before sync and inside every intent. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-13 — Onboarding (step by step) · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §10; Android v1.3 §5.3, v1.4 Y2. **Design:** `docs/android/v1.4/design/248`, `250`.
**Build:** `Onboarding/Steps` (Core), `OnboardingViewModel` (Features, frozen list, every outcome
advances, re-check mode), `OnboardingScreen` (counter «مرحلهٔ n از N», segmented bar, settings button
when denied). Start route until `onboarding_done`.
**Tests:** OI01–OI07. Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-13 from docs/ios/PLAN-iOS.md.
OI01–OI07 are fixed truth: a denial never ends onboarding early. Push and confirm CI green.
End with the Done block and "Next session: /clear".
```

## iOS-14 — Home view model · Sonnet · After: `/compact`

**Read:** Android v1.0 §10.2 (Home), v1.1 §4.2 (1.0 subset). **Build:** `HomeViewModel` (sections
«امروز», «پیش‌رو», «غیرفعال», card data, toggle, delete → undo, empty state, identities
`"<kind>:<id>"`).
**Tests:** sectioning at 23:59 / 00:00, undo, keys unique.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-14 from docs/ios/PLAN-iOS.md.
Texts as LocalizedText; time from Clock. End with the Done block and "Next session: /compact".
```

## iOS-15 — Home screen & cards · Sonnet · After: `/clear`

**Design:** `docs/android/design/10`–`15`. **Build:** `HomeScreen` (header, sections, empty state, FAB
«یادآور جدید», undo snackbar), `ReminderCard`, settings entry. Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-15 from docs/ios/PLAN-iOS.md.
Match boards 10–15 (RTL/LTR, light/dark). Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-16 — Jalali date picker & 24-hour time picker · Sonnet · After: `/clear`

**Design:** `docs/android/design/34`–`37`, `02-time-picker-component.png`.
**Build:** month-grid helper (Core), `JalaliDatePicker`, `TimePicker24` (boxes, grids, keyboard mode).
**Tests:** grid helper (1 Aban 1405 → 6 blanks; Esfand 1405 = 29, 1408 = 30). Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-16 from docs/ios/PLAN-iOS.md.
Saturday-first grid from the Jalali engine. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-17 — Editor view model · Sonnet · After: `/compact`

**Read:** Android v1.0 §10.2 (Editor), corrections C2, C4. **Build:** `EditorViewModel` (new/edit,
fields, frequency switching, weekday set, day of month, next-ring preview, validation: empty title,
weekly without day, Once in the past; save; delete event).
**Tests:** validation, preview per frequency, save mapping.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-17 from docs/ios/PLAN-iOS.md.
Preview via NextOccurrence with the Clock. End with the Done block and "Next session: /compact".
```

## iOS-18 — Editor screen · Sonnet · After: `/clear`

**Design:** `docs/android/design/20`–`33`. **Build:** `EditorScreen` (frequency segmented control,
weekday chips, day-of-month sheet (1.0 grid), date/time fields with the pickers, next-ring line, Save,
delete with confirmation → Home undo). Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-18 from docs/ios/PLAN-iOS.md.
Match boards 20–33. Push and confirm CI green. End with the Done block and "Next session: /clear".
```

## iOS-19 — In-app alarm screen & snooze sheet · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §9.5, §18; Android v1.0 §10.3 (long-press). **Design:** `docs/android/design/40`–`45`.
**Build:** `AlarmViewModel` (Features), `AlarmScreen` (`fullScreenCover`, time, date, title, description,
chip, «تعویق…», `LongPressButton` 1 s with fill + accessibility action), `SnoozeSheet` (1.0 presets +
custom time), plays the alarm tone in-app until an action.
**Tests:** long-press logic with a test clock (< 1 s nothing, ≥ 1 s once), snooze targets. Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-19 from docs/ios/PLAN-iOS.md.
Dismiss is the 1-second long-press. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-20 — Settings, What's new, iOS 1.0.0 · Sonnet · After: `/clear`

**Read:** Android v1.0 §10.2 (Settings), §13. **Build:** `SettingsScreen` 1.0 (theme, language,
default snooze, permissions status, version), What's new dialog, `MARKETING_VERSION 1.0.0` /
`10000`, `CHANGELOG` `## iOS 1.0.0 (debug)`, `scripts/mac/debug-run.sh` (DEBUG-WORKFLOW §3), tag
`ios-v1.0.0`. Push (CI).
**Tests:** settings writes, version text fa/en.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-20 from docs/ios/PLAN-iOS.md.
No release signing. Push, confirm CI green, tag ios-v1.0.0 and push the tag. End with the Done block,
"Next session: /clear", then print Gate 1.0.
```

## Gate 1.0

```
[ ] Windows: swift test green (N01–N20, §5.3, AP, NP, OI, v1.0 §6.4 rows, CU01/04/05)
[ ] GitHub Actions: run for ios-v1.0.0 green
[ ] DEVICE LATER (DEBUG-WORKFLOW §4): I-01 … I-07
Then: /clear
```

---

# Group 1.1 — iOS 1.1.0 (= Android 1.1)

## iOS-21 — Amounts, finance model, schema v2, payments repo · Opus · After: `/clear`

**Read:** Android v1.1 §3, §8.1, §9; handbook §5.
**Build:** `Format/AmountText` (group, words, parse), `Finance`, `Payment` models, schema v2 migration
(identical to Android v2), `SQLitePaymentRepository`, reminder mapper finance fields (blank → NULL).
**Tests:** §8.1 table fa + en; v1 → v2 migration equals fresh v2; payment unique index.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-21 from docs/ios/PLAN-iOS.md.
Amounts Int64; v1→v2 migration additive and tested. End with the Done block and "Next session: /clear".
```

## iOS-22 — Ledger use cases & financial catch-up · Opus · After: `/clear`

**Read:** Android v1.1 §4 (final state per handbook §7), v1.2 §7.1, v1.4 §10 (UN01).
**Build:** `MaterializeDue`, `MarkPaid` (due-today path; payable only), `UndoPaid`, `MarkUnpaid`
(ReminderGone), delete/restore with UNPAID rows, catch-up L01/L03/L13 (CU02, CU03); fixture F.
**Tests:** LV1, LV2, LV5–LV8, OR01–OR02, UN01, CU02, CU03, AP02, AP03, AP05.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-22 from docs/ios/PLAN-iOS.md.
No paying early. Ledger writes in one Transaction. Fixture F built once in Tests/Fixtures.
End with the Done block and "Next session: /clear".
```

## iOS-23 — Month summary, day-before notices · Opus · After: `/clear`

**Read:** Android v1.1 §5–§6, v1.2 §7.2. **Build:** `MonthSummary`, `PreNoticeRule`, notices in
`NotificationPlan` (master switch; per-item from 1.2 defaults on).
**Tests:** fixture F Mehr + Aban table; PN01–PN09, PN11, PN12; NP01, NP03.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-23 from docs/ios/PLAN-iOS.md.
Reproduce Android v1.1 §6.2 exactly; received checks are never expenses. End with the Done block and
"Next session: /clear".
```

## iOS-24 — Archive report & share text · Sonnet · After: `/clear`

**Read:** Android v1.1 §7, v1.3 §7, v1.4 §10–§12. **Build:** `ArchiveReport` (default range rule, live
inputs), `ReportText` (collected checks itemised). Fixtures F+, G.
**Tests:** AR01, AR03–AR06; fixture G totals; **§12 share text exactly** fa + en; collected-only month.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-24 from docs/ios/PLAN-iOS.md.
The Android v1.4 §12 share text must match character for character. End with the Done block and
"Next session: /clear".
```

## iOS-25 — Home 1.1: financial cards, overdue, summary card · Sonnet · After: `/clear`

**Design:** `docs/android/v1.1/design/50`–`57`. **Build:** HomeViewModel 1.1 (sections «معوق»,
«امروز», «پیش‌رو», «غیرفعال»; unpaid rows as cards; summary card data), `FinancialCard` (states;
overdue on `overdueContainer`; Paid only when payable), summary card. Push (CI).
**Tests:** LV1 sections; summary card values on fixture F.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-25 from docs/ios/PLAN-iOS.md.
LV1 is fixed truth. Push and confirm CI green. End with the Done block and "Next session: /clear".
```

## iOS-26 — Editor financial section & validation · Opus · After: `/clear`

**Read:** Android v1.1 §8.2, V1, V2, L11–L12. **Design:** `docs/android/v1.1/design/60`–`69`.
**Build:** financial fields in `EditorViewModel` + `FinanceSection` view (switch, categories, amount
field with words helper, installment fields, check fields with grouped Sayad ID, notice preview line),
L12 confirm dialog. Push (CI).
**Tests:** every §8.2 rule; L12 only with unpaid rows.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-26 from docs/ios/PLAN-iOS.md.
Validation exactly Android v1.1 §8.2. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-27 — Summary screen & archive screen · Sonnet · After: `/clear`

**Design:** `docs/android/v1.1/design/80`–`95`. **Build:** `SummaryScreen` (this/next month, totals,
received checks, categories, list, empty), `ArchiveScreen` 1.1 (range dialog, category chips, totals,
month groups, `ShareLink` with the report text, empty). Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-27 from docs/ios/PLAN-iOS.md.
Numbers only from MonthSummary/ArchiveReport. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-28 — Paid on the alarm screen, iOS 1.1.0 · Sonnet · After: `/clear`

**Design:** `docs/android/v1.1/design/70`, `71`. **Build:** financial alarm screen (filled Paid /
«وصول شد» when payable, amount line, category chip), financial AlarmKit secondary title; version
1.1.0 / 10100, CHANGELOG, What's new, tag `ios-v1.1.0`. Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-28 from docs/ios/PLAN-iOS.md.
Push, confirm CI green, tag ios-v1.1.0. End with the Done block, "Next session: /clear", then print
Gate 1.1.
```

## Gate 1.1

```
[ ] swift test green (amounts, LV, PN, fixture F summary, fixture G share text, AR, CU02/03, AP)
[ ] CI green for ios-v1.1.0; migration v1→v2 test listed in the report
[ ] DEVICE LATER: I-08 … I-10
Then: /clear
```

---

# Group 1.2 — iOS 1.2.0 (= Android 1.2)

## iOS-29 — Snooze up to 24 h & entry points · Sonnet · After: `/clear`

**Read:** Android v1.2 §5, v1.3 §6, W1, W4. **Design:** `docs/android/v1.2/design/100`–`113`.
**Build:** `SnoozeOptions` final (10 presets, duration ≤ 1440, custom time, «فردا همین ساعت», note with
time), `SnoozeSheet` final, `DurationPicker`; entry from the missed notice and from Home.
**Tests:** SN01–SN13. Push (CI).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-29 from docs/ios/PLAN-iOS.md.
SN01–SN13 are fixed truth. Push and confirm CI green. End with the Done block and "Next session: /clear".
```

## iOS-30 — Schema v3, attachments, ownership, payability · Opus · After: `/compact`

**Read:** Android v1.2 §4, §6.6, §7; v1.6.1 §3. **Build:** schema v3 migration (`preNoticeEnabled`,
`attachments`), `SQLiteAttachmentRepository`, `Photos/Ownership` (MAX_PHOTOS 10, positions, moves in
the ledger transaction), `ImageSizing`, `Payability`, per-item notice switch in `PreNoticeRule`.
**Tests:** v2→v3 migration; IM01–IM07, AT01b, AT02b, AT03–AT09, PK01; PY01–PY08; PN13–PN15.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-30 from docs/ios/PLAN-iOS.md.
Photo moves inside the ledger transaction; one limit constant. End with the Done block and
"Next session: /compact".
```

## iOS-31 — Photo platform · Opus · After: `/clear`

**Read:** TECHNICAL-iOS §11. **Build:** `PhotoImporter` (ImageIO, ≤ 2048, JPEG 0.85, no metadata),
`PhotoLibrarySaver` (add-only, fallback), `CameraPicker`, screen-level presentation helpers
(PhotosPicker with `maxSelectionCount = remaining`), `AttachmentFiles` (paths, backup exclusion),
orphan janitor at start, `NSCameraUsageDescription`/`NSPhotoLibraryAddUsageDescription`. Push (CI).
**Tests:** janitor selection (pure); CI green.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-31 from docs/ios/PLAN-iOS.md.
Every photo re-encoded without metadata; pickers presented only by screens. Push and confirm CI
green. End with the Done block and "Next session: /clear".
```

## iOS-32 — Photos section, viewer, payment detail · Sonnet · After: `/clear`

**Design:** `docs/android/v1.2/design/120`–`137`. **Build:** `PhotosViewModel` (Existing/Pending
owners), `PhotosSection`, add sheet, `PhotoViewer` (page, zoom, share, delete wording per owner),
`PaymentDetailScreen` (facts, photos; unmark placement per 1.6.2 comes in iOS-37 — none at the bottom).
Push (CI).
**Tests:** view-model rules (counter, disabled at 10, pending attaches after save).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-32 from docs/ios/PLAN-iOS.md.
Nothing at the bottom of payment detail. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-33 — Editor 1.2, Persian first, name, icon, iOS 1.2.0 · Sonnet · After: `/clear`

**Design:** `docs/android/v1.2/design/160`–`173`. **Build:** editor notice switch states, installment
fields empty with hints, photos section in the editor, Persian-first rule (`locale_initialized`),
display name «روزبان», AppIcon = `docs/ios/assets/icons/AppIcon-1.2-concept3-1024.png`; Paid only from
the due day on cards; version 1.2.0 / 10200; tag `ios-v1.2.0`. Push (CI).
**Tests:** five notice-switch states; LG-equivalent first-launch cases.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-33 from docs/ios/PLAN-iOS.md.
Push, confirm CI green, tag ios-v1.2.0. End with the Done block, "Next session: /clear", then print
Gate 1.2.
```

## Gate 1.2

```
[ ] swift test green (SN, IM, AT, PY, PN13–15, v2→v3)
[ ] CI green for ios-v1.2.0
[ ] DEVICE LATER: I-11 … I-13
Then: /clear
```

---

# Group 1.3 — iOS 1.3.0 (= Android 1.3)

## iOS-34 — Schema v4 snapshots, orphans, unmark rules, iOS 1.3.0 · Opus · After: `/clear`

**Read:** Android v1.3 §8–§9. **Build:** schema v4 migration with backfill (Android `MIGRATION_3_4`
SQL), snapshots on payment creation, payment detail reads only the snapshot, orphan-owner cleanup,
unmark hidden when the reminder is gone; version 1.3.0 / 10300; tag `ios-v1.3.0`. Push (CI).
**Tests:** MG01–MG04 on Windows SQLite, SS01–SS02, OR03–OR06.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-34 from docs/ios/PLAN-iOS.md.
MG, SS, OR rows are fixed truth. Push, confirm CI green, tag ios-v1.3.0. End with the Done block,
"Next session: /clear", then print Gate 1.3.
```

## Gate 1.3

```
[ ] swift test green (MG01–04, SS, OR); CI green for ios-v1.3.0
[ ] DEVICE LATER: I-14
Then: /clear
```

---

# Group 1.4 — iOS 1.4.0 (= Android 1.4)

## iOS-35 — Schema v5, silent reminders, last day, sound rule · Opus · After: `/clear`

**Read:** Android v1.4 §3–§5, v1.5 R9; TECHNICAL-iOS §14. **Build:** schema v5 migration (Android
`MIGRATION_4_5`), `soundEnabled` in model/editor VM, `SoundChoice` rule (chosen → default tone →
silence), «آخرین روز ماه» checkbox in the day sheet (stores 31) + label everywhere, silent chip on
cards and alarm screen, `silence` sound in AlarmPlan. Push (CI).
**Tests:** MV01–MV04, LD01–LD06, AP08, sound-choice cases.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-35 from docs/ios/PLAN-iOS.md.
Day 31 = last day; checkbox under the grid. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-36 — Archive tabs, row menu, receipts from the menu · Sonnet · After: `/compact`

**Read:** Android v1.4 §8–§9, v1.6.1 §2, v1.6.2 §2–§3. **Design:** `docs/android/v1.4/design/200`–`215`.
**Build:** archive tabs «گزارش» / «پرداخت‌ها» (report single column with bars; list with ✓, late badge,
«وصول», 📎, chevron, ⋮), row tap → detail with the **real id**, menu «افزودن رسید» (screen-level picker,
pending payment id in screen state), «جزئیات پرداخت», «علامت پرداخت‌نشده» with confirmation (hidden
when the reminder is gone). Push (CI).
**Tests:** RX05 (id), view-model tests for RC03–RC05 and UM05 equivalents.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-36 from docs/ios/PLAN-iOS.md.
Row taps carry the payment's real id; «افزودن رسید» uses the screen's picker. Push and confirm CI
green. End with the Done block and "Next session: /compact".
```

## iOS-37 — Payment detail menu, re-check, Settings 1.4 · Sonnet · After: `/clear`

**Read:** Android v1.6.2 §3, v1.4 §7.2, §11. **Design:** `docs/android/v1.4/design/240`–`251`.
**Build:** payment detail toolbar ⋮ with unmark + confirmation (nothing at the bottom), re-check mode
entry «بررسی دوباره دسترسی‌ها» and the all-granted dialog, Settings sections 1.4 (no vibration switch;
permissions rows for notifications, alarms, camera, photo saving). Push (CI).
**Tests:** UM01–UM04 equivalents (view model), OI05–OI07.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-37 from docs/ios/PLAN-iOS.md.
Nothing at the bottom of payment detail; unmark always confirmed. Push and confirm CI green.
End with the Done block and "Next session: /clear".
```

## iOS-38 — Reminder sound picker, iOS 1.4.0 · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §14. **Design:** `docs/android/v1.4/design/244`–`247`.
**Build:** `SoundPickerViewModel` + sheet (bundled tones with preview, file import → `Library/Sounds`,
≤ 30 s check, missing-file fallback text), Settings row; version 1.4.0 / 10400; tag `ios-v1.4.0`.
Push (CI).
**Tests:** picker rules (select, import accepted/rejected, fallback).

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-38 from docs/ios/PLAN-iOS.md.
Push, confirm CI green, tag ios-v1.4.0. End with the Done block, "Next session: /clear", then print
Gate 1.4.
```

## Gate 1.4

```
[ ] swift test green (MV, LD, RX05, UM, OI, sound rules); CI green for ios-v1.4.0
[ ] DEVICE LATER: I-15 … I-17
Then: /clear
```

---

# Group 1.5 — iOS 1.5.0 (= Android 1.5)

## iOS-39 — Motion tokens, Paid button, Reduce Motion · Sonnet · After: `/compact`

**Read:** Android v1.5 §6, v1.6 §8 (B2). **Build:** motion tokens, `PaidButton` (label kept invisible
for fixed width, ✓, taps ignored while pending, commit after 350 ms, immediate with Reduce Motion), list
transitions, tab crossfade, bars grow, onboarding slide. Push (CI).
**Tests:** AN01–AN04 (Features with a test clock), PB01 logic.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-39 from docs/ios/PLAN-iOS.md.
One tap = one payment; Reduce Motion respected. Push and confirm CI green. End with the Done block and
"Next session: /compact".
```

## iOS-40 — Chime, haptics, icon B, iOS 1.5.0 · Sonnet · After: `/clear`

**Read:** TECHNICAL-iOS §14. **Build:** `ConfirmPolicy` (Core), `Chime` (AVAudioPlayer, `.ambient`),
success haptic, «صدای تأیید» setting, chime after the in-app alarm sound stops; AppIcon =
`AppIcon-1.5-B-1024.png`; version 1.5.0 / 10500; tag `ios-v1.5.0`. Push (CI).
**Tests:** CF-iOS1–3.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-40 from docs/ios/PLAN-iOS.md.
The chime never overlaps the alarm sound. Push, confirm CI green, tag ios-v1.5.0. End with the Done
block, "Next session: /clear", then print Gate 1.5.
```

## Gate 1.5

```
[ ] swift test green (AN, PB, CF-iOS); CI green for ios-v1.5.0
[ ] DEVICE LATER: I-18
Then: /clear
```

---

# Group 1.6 — iOS 1.6.2 (= Android 1.6–1.6.2)

## iOS-41 — Schema v6, installment completion · Opus · After: `/clear`

**Read:** Android v1.6 §3–§5. **Build:** schema v6 migration with backfill (Android `MIGRATION_5_6`),
`InstallmentCompletion`, L04 change (stays enabled), `CompleteInstallments`, `UndoCompleteInstallments`,
pay results with `finishedLoan`.
**Tests:** MV601–MV605, IC01–IC06, LV9b–LV9f.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-41 from docs/ios/PLAN-iOS.md.
MV60x, IC and LV9 rows are fixed truth; nothing ends a loan automatically. End with the Done block and
"Next session: /clear".
```

## iOS-42 — Finished-loan dialog, card and flows · Sonnet · After: `/clear`

**Read:** Android v1.6 §6. **Build:** `LoanFinishedDialog`, «اقساط تمام‌شده» section and card,
snackbar «یادآور به پایان رسید» + undo, flow from Home (no undo snackbar stacking), from the in-app
alarm screen (after chime), and from the missed-notice path (card waits). Push (CI).
**Tests:** FD01–FD07 equivalents in Features.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-42 from docs/ios/PLAN-iOS.md.
The dialog never stacks with the undo snackbar. Push and confirm CI green. End with the Done block and
"Next session: /clear".
```

## iOS-43 — Home month pager · Sonnet · After: `/clear`

**Read:** Android v1.6 §7. **Build:** `SummaryPager` (`TabView(.page)`, 2 pages from MonthSummary,
equal heights, dots, layout direction from the language, tap → summary of that month, hidden without
financial reminders). Push (CI).
**Tests:** HP01–HP02, HP04 (view model), HP03 navigation intent.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-43 from docs/ios/PLAN-iOS.md.
Numbers only from MonthSummary; equal page heights. Push and confirm CI green. End with the Done block
and "Next session: /clear".
```

## iOS-44 — iOS 1.6.2 parity release (debug) · Sonnet · After: `/clear`

**Build:** version 1.6.2 / 10602; What's new; CHANGELOG `## iOS 1.6.2 (debug) — parity with Android
1.6.2`; README (Windows + CI + Mac debug); every BACKLOG row has a Status; parity table in README
(each Android 1.6.2 feature → iOS screen/rule or documented difference, TECHNICAL §18); tag
`ios-v1.6.2`. Push (CI).
**Tests:** full suite.

**Prompt**
```
Use the roozban-ios skill. Run Phase iOS-44 from docs/ios/PLAN-iOS.md.
No new features. Push, confirm CI green, tag ios-v1.6.2. End with the Done block, "Next session:
/clear", then print Gate 1.6.2.
```

## Gate 1.6.2 — Parity

```
[ ] swift test green — full suite; CI green for ios-v1.6.2
[ ] README parity table complete; BACKLOG all rows have a Status
[ ] git tags ios-v1.0.0 … ios-v1.6.2 present on GitHub
[ ] DEVICE LATER: I-19, I-20, then the full regression I-21 (DEBUG-WORKFLOW §4) on a Mac + iPhone
[ ] Release track (signing, distribution) — not started; ask when you want to plan it
```
