# روزبان for iPhone (native Swift) — docs index

| What | File |
|---|---|
| Specification (iOS 26+, Swift 6, SwiftUI) | `docs/ios/TECHNICAL-iOS.md` |
| Plan: 44 phases, iOS 1.0.0 → 1.6.2, prompts, gates | `docs/ios/PLAN-iOS.md` |
| Debug build workflow (Windows, CI, Mac + iPhone) | `docs/ios/DEBUG-WORKFLOW.md` |
| Decisions and differences | `docs/ios/BACKLOG.md` |
| Device results | `docs/ios/DEVICE-LOG.md` |
| iOS-only strings | `docs/ios/strings-ios.json` |
| How Claude Code works here | `.claude/skills/roozban-ios/SKILL.md` |
| Android reference (read-only) | `docs/android/` — start with `ANDROID-HANDBOOK.md` |

Assets (`docs/ios/assets/`):
- `icons/AppIcon-1.2-concept3-1024.png` — icon from iOS 1.2 (concept 3, flat); `icons/AppIcon-1.5-B-1024.png` — icon from iOS 1.5 (gradient B). Opaque 1024 × 1024; iOS rounds the corners.
- `sounds/tone_roozban.wav` (default alarm tone), `tone_bell.wav`, `tone_marimba.wav` — 6 s alarm tones; `silence.wav` — silent reminders; `confirm_chime.wav` — the approved cue1 chime (0.38 s). All synthesized for this app.
