# روزبان for iPhone — Debug Build Workflow

Development and coding happen **only on Windows**. Compilation is checked by **GitHub Actions
(macOS runner)** on every push. A Mac is needed only to **install a debug build on your iPhone**
and run the device checks — whenever you have one. No release signing or deployment here.

---

## 1. Day to day (Windows)

| Step | Command / action |
|---|---|
| Run a phase | Claude Code in the repo root, paste the phase prompt (PLAN-iOS) |
| Local tests | `cd Packages\RoozbanKit` → `swift build` → `swift test` |
| Compile check of the whole app | Claude Code pushes; CI builds the app for iOS unsigned. Watch: `gh run watch --exit-status` · failures: `gh run view --log-failed` |
| Strings | `swift run roozban-tools strings` (regenerates `App/Resources/Localizable.xcstrings`) |
| Schema | `swift run roozban-tools schema` |

A phase that touches `App/` or `project.yml` is `Done` only when its CI run is green.

### Windows limitations (and what we do instead)

| Limitation | Workaround |
|---|---|
| SwiftUI, UIKit, AlarmKit, UserNotifications, Photos, AVFoundation, ImageIO exist only in Apple's SDK | Code using them lives only in `App/`; it is compiled by CI. All logic is in the three cross-platform targets and tested on Windows |
| No Xcode, simulator or Previews | Screens are built from the Android boards; visual checks happen at device gates |
| `.xcodeproj` cannot be maintained by hand | XcodeGen `project.yml`; CI and the Mac generate the project |
| SQLite not available to Swift on Windows by default | Vendored amalgamation (`CSQLite`) — same code tested on Windows and run on iOS |
| No signing on Windows | Signing only on the Mac with your free Apple ID (§2) |
| `App/` code shows errors in VS Code on Windows | Expected; trust CI |

---

## 2. One-time Mac setup (when you have a Mac)

1. Install **Xcode** (version with the iOS 26 SDK or newer) from the App Store; open it once, accept
   the license, install the iOS platform when asked.
2. Install Homebrew (brew.sh) and then `brew install xcodegen`.
3. Xcode → Settings → **Accounts** → add your Apple ID → a **"(Personal Team)"** appears.
4. Clone the repository: `git clone <your repo URL>` and `cd roozban-ios-swift`.
5. iPhone (iOS 26+): connect with a cable → **Trust This Computer**.
6. iPhone: Settings → Privacy & Security → **Developer Mode** → on → restart → confirm.

Free Apple ID limits: up to 3 devices, up to 3 apps per device, provisioning profiles expire after
**7 days** (then just run again from Xcode). No release signing.

## 3. Build and run on the iPhone

**With Xcode (recommended the first time):**

```bash
git pull
xcodegen generate
open Roozban.xcodeproj
```

In Xcode: select target **Roozban** → Signing & Capabilities → **Team: (Personal Team)**
(automatic signing). The debug bundle id is `com.partertebat.dayguardian.dev`; if Xcode says it is
unavailable, change only the last part locally (e.g. `.dev2`) — do not commit that change.
Choose your iPhone as the run destination → **Run (⌘R)**. First launch: on the iPhone, Settings →
General → VPN & Device Management → trust your developer app.

**From the terminal (afterwards):**

```bash
scripts/mac/debug-run.sh "<iPhone name>" <TEAM_ID>
```

The script runs `xcodegen generate`, `xcodebuild … -allowProvisioningUpdates DEVELOPMENT_TEAM=<id>
build` for the device and installs + launches with `xcrun devicectl`. The team id is shown in Xcode
(Signing) — it is passed on the command line, never committed.

**Logs:** Xcode → Debug area console, or Console.app filtered by "Roozban".

**When something only fails on the device:** start Claude Code on the Mac in the repo and use:

```
Use the roozban-ios skill. Device issue on the iPhone: <what you saw>. Reproduce with
xcodebuild/devicectl logs, find the cause, fix it in the code (keep all coding rules), run swift test
and push for CI. Record the result in docs/ios/DEVICE-LOG.md. End with the Done block.
```

---

## 4. Device checklists (record results in `docs/ios/DEVICE-LOG.md`)

| ID | Milestone | Check | Android equivalent |
|---|---|---|---|
| I-01 | 1.0 | Onboarding asks notifications then alarms, «مرحلهٔ n از ۲»; denying one still shows the next | X1b |
| I-02 | 1.0 | Lock the iPhone; a reminder 2 min ahead rings as a system alarm (lock screen, sound) | M1 |
| I-03 | 1.0 | Force-quit the app → the alarm still rings; restart the iPhone → it still rings | M2, M4 |
| I-04 | 1.0 | Stop on the system alert → next occurrence correct after opening the app | — |
| I-05 | 1.0 | Secondary button «باز کردن» → in-app alarm screen; hold «بستن زنگ» < 1 s nothing, 1 s dismisses | C1 |
| I-06 | 1.0 | Ignore an alarm → «یادآور از دست رفته» notice ~1 min later; its «تعویق…» opens the snooze sheet | M9 |
| I-07 | 1.0 | Persian RTL and English LTR (live switch), light/dark, Vazirmatn | M12 |
| I-08 | 1.1 | Financial reminder: day-before notice arrives; switch off → none | F2 |
| I-09 | 1.1 | Ignore a financial due → next day red in «معوق»; Paid from Home and from the in-app alarm screen | F4, F5 |
| I-10 | 1.1 | Summary card and screen match a hand sum; archive share text | F7, F10 |
| I-11 | 1.2 | Snooze presets, «فردا همین ساعت», 24 h limit | V1 |
| I-12 | 1.2 | Camera (asks once), library limited to free slots, 10 max, photo has no location, gallery copy, removing keeps the Photos copy | V2–V6 |
| I-13 | 1.2 | No Paid before the due day; Paid from 00:00 | V8 |
| I-14 | 1.3 | Pay a Once check, delete the reminder → payment detail still shows bank/number/Sayad ID; no unmark | X3 |
| I-15 | 1.4 | RX-gate: archive «پرداخت‌ها» → row → detail → receipts → viewer; row ⋮ → «افزودن رسید» appears | RX |
| I-16 | 1.4 | Last day of month label and next ring; silent reminder alert vibrates without sound; reminder sound picker + imported file | Z4–Z6 |
| I-17 | 1.4 | Re-check permissions from Settings; unmark only from menus with confirmation | Z7, UM |
| I-18 | 1.5 | Paid: ✓, chime (not on silent), haptic, one payment per double tap; Reduce Motion | Q2–Q8 |
| I-19 | 1.6 | Finished loan: dialog, card, undo; from the alarm screen | G1–G5 |
| I-20 | 1.6 | Pager: swipe to next month (RTL), dots, tap opens the month; equal heights | G6 |
| I-21 | 1.6.2 | Full regression I-01…I-20 on one fresh install | — |
