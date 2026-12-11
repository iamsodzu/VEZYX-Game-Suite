# VEZYX Gaming Suite — Functional Audit Status

Audit baseline: source package used by the successful 0.15.0 build, before the pending 0.15.1 changes. This is a code-level audit, not a claim that every feature has been exercised on the user's Windows PC.

## Fixes prepared for 0.15.1 (pending CI)

- **Concurrent game sessions:** the previous tracker stored only one `_current` session, even when several supported games were running. The 0.15.1 patch tracks each process instance by PID + process start time, samples CPU/RAM independently, exposes active sessions, and shows them on the dashboard.
- **Replay watcher lifecycle:** watchers previously started only while Replay Lab was open and were stopped on navigation. New replay files created while the user was playing elsewhere could therefore be missed until another scan. The 0.15.1 patch starts lightweight watchers at application startup and stops them only when the main window closes.
- **Source artifact hygiene:** the source archive was packaged after build from the entire source tree, including `bin` and `obj`. The 0.15.1 workflow excludes generated build/cache directories.
- **Version discipline:** the 0.15.1 workflow updates the project Version property before restore/build and verifies the exact version and uniquely versioned artifacts.
- **Product baseline:** `PRODUCT-REQUIREMENTS.md` records the full 45-answer interview.

## Confirmed functional gaps to address

### Replay Intelligence Center — first full-release priority

1. **Native replay parsing is currently game-limited.** Structured parsers are wired for Dota 2 and CS2. Other games can be indexed as files or analyzed as video, but they do not yet receive equivalent native event/statistics parsing.
2. **The event report is not yet a navigable match timeline.** Events are rendered in data grids. The current report does not provide a unified time ruler, seek controls, or a reliable jump into a replay at a selected event. Some overview copy currently overstates this capability.
3. **Replay metadata is partial.** The library indexes file path, size, timestamps, hash/duplicates and a limited game key. Player/team/map/mode/hero metadata is available only after supported parsers return it; it is not universal across games.
4. **Long-term player development is incomplete.** Match parsing and AI review exist, but robust cross-match trend aggregation and evidence-backed recurring-error detection still need to be implemented.

### Overlay, AI and capture

5. **Competitive Safe Mode currently hides the external overlay over a foreground game and blocks Auto Coach.** This is conservative, but it means the in-game overlay is unavailable by default. Safe Mode does prohibit injection, game-memory reads and invasive hooks; whether a plain external WPF window should be allowed with an explicit per-game opt-in needs a deliberate security decision.
6. **Exclusive fullscreen is a known capture limitation.** Screenshot capture uses documented GDI/BitBlt APIs and explicitly reports that exclusive fullscreen or protected surfaces may produce a black frame. The user selected exclusive fullscreen, so reliable screen-based AI analysis is not yet guaranteed in that mode.
7. **Voice is not push-to-talk yet.** The current overlay voice button records a fixed eight-second sample; it is not a hold-to-talk interaction.
8. **Overlay hotkey is fixed.** Ctrl+Shift+Space is registered through Windows; there is no user-configurable hotkey editor yet.
9. **Proactive coaching is periodic screenshot analysis, not event-driven coaching.** It is opt-in and throttled to roughly once per minute, but per-game policy and low-cost event triggers remain future work.
10. **Cloud AI routing is not implemented as a provider system.** The current AI path is built around an Ollama-compatible endpoint. Per-task local/cloud provider selection, consent prompts and explicit cloud-data controls still need implementation.

### Audio, mouse and device profiles

11. **Audio Lab is an analysis prototype, not a complete audio control suite.** It enumerates endpoints and analyzes a short Windows loopback capture. It does not yet provide headphone/channel validation, end-to-end latency tests, EQ control or per-game audio profile switching.
12. **Mouse Lab is largely read-only.** It reads Windows pointer settings, measures observed Raw Input cadence and offers a manual eDPI calculator. It does not read or control DPI/profile memory for Sensei Ten or other vendor devices without a supported public API.
13. **Game Profiles are primarily guidance text.** They are not yet a unified, automatically applied profile system for audio, mouse, overlay and per-game preferences.

### Platform, UX and reliability

14. **Navigation is still a left sidebar**, not the requested top-tab structure. The visual redesign remains a separate planned stage.
15. **Notifications are not a complete system.** Critical device/error notification policies still need a real notification pipeline and user controls.
16. **Backup/restore is not implemented** for settings, profiles and statistics.
17. **Automated tests are missing.** The current workflow performs source-level string/wiring assertions and a Release build/publish, but it does not run unit tests, integration tests or end-to-end Windows scenarios. Compilation must not be treated as functional acceptance.

## Security and evidence rules

- Keep Competitive Safe Mode strict by default. Never add game-process injection, memory reads, input automation or undocumented hooks to make a feature work.
- Any external overlay/capture path must be separately assessed per game and clearly communicate compatibility limitations.
- Every AI conclusion should distinguish parsed facts from inference and expose uncertainty where the source data is incomplete.
- Heavy work must remain user-triggered or deferred until after gameplay, consistent with `PRODUCT-REQUIREMENTS.md`.
