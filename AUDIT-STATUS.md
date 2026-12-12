# VEZYX Gaming Suite — Functional Audit Status

Audit snapshot: VEZYX 0.16.1 on `main` (commit `d60f038d26ad7172d304ecfc3de869b0664c7d63`, 2026-12-12). This is a source/CI audit, not a claim that every feature has been exercised on the user's Windows PC.

## Visual release 0.17.0

- The 0.17.0 visual redesign uses the VEZYX midnight-blue / violet / restrained-cyan identity, flatter content sections, selective depth and slim themed scrollbars.
- Overview hierarchy, game-profile status composition and Overlay question/action hierarchy were redesigned. The Overlay question now uses a placeholder and microphone items use the friendly device name.
- GitHub Actions run 48979883546 completed successfully: patch application, source-level regression checks, .NET restore, Release build, self-contained Windows x64 publish, version verification and source packaging all passed.
- CI success confirms compilation and packaging. It does not replace visual runtime testing on the target PC, multi-resolution checks or in-game performance measurements.

## Visual polish release 0.17.1

- Main shell and selected navigation states now use the same VEZYX midnight-blue / violet palette.
- Replay report tabs, KPIs and event timeline surfaces were brought into the same flat editorial visual system.
- Scrollbar Track now binds its range, value, viewport and orientation so the thumb is functional; horizontal bars receive a thin horizontal layout.
- GitHub Actions run 48980826097 completed successfully: patch checks, source-level verification, .NET restore, Release build, self-contained Windows x64 publish, version verification and source packaging all passed.
- Runtime appearance, actual DPI scaling and in-game overlay behavior still require confirmation on the target Windows PC.

## Current release and verified CI scope

- The 0.15.1 multi-game session tracking, application-lifetime replay watchers, version metadata and clean source packaging are included in the current build.
- The 0.15.3 overlay response follow-tail fix and hold-to-talk voice capture are included. Push-to-talk stops on release, device stop or the 30-second safety timeout; capture uses the local Windows speech recognizer.
- The 0.16.0 visual refresh established the graphite/indigo/cyan design system and refreshed the overview.
- VEZYX 0.16.1 replaces the 14-item sidebar with seven top-level destinations, contextual sub-navigation and a default Simple mode. Expert mode reveals technical destinations. Page headings and descriptions now live in the application shell, avoiding duplicate headings inside views.
- GitHub Actions run `48970674062` completed successfully for `main`. It applied the navigation and replay timeline patches, restored, built Release, published self-contained Windows x64, verified version `0.16.1`, packaged source and uploaded both application and source artifacts.
- CI success proves patch application and compilation/publication. It does not replace runtime validation on the target PC, real replay fixtures, anti-cheat compatibility checks or FPS/frametime A/B measurements.

## Confirmed functional gaps — implementation queue

### 1. Replay Intelligence Center — first full-release priority

1. **Native replay parsing is game-limited.** Structured parsers currently cover Dota 2 and CS2. Other games may be indexed, but must not be presented as having equivalent native event/statistics parsing.
2. **The first unified event timeline is present, but it is not replay scrubbing.** The 0.16.0 report now combines supported event categories on a time ruler, provides a category filter, sortable event table, selected-event details and an untimed-event count. Timeline markers do not seek the game client or control playback. Reliable timestamp semantics, player/team filters, real-demo validation and jump-to-moment behavior remain outstanding.
3. **Replay metadata is partial.** File identity, path, size, timestamps, hash/deduplication and supported parser metadata are available in different stages. Player/team/map/mode/hero metadata is not universal.
4. **Long-term player development is incomplete.** Cross-match trend aggregation, recurring-error detection and evidence-backed progression reports remain to be implemented.
5. **Map visualization is partial.** Dota position data is preserved, but a proper map-backed movement explorer/heatmap is outstanding. CS2 coordinates are not yet a radar-backed tactical map.
6. **Replay media conveniences remain outstanding.** Map previews, hero/item/weapon icon packs and a playable scrubber are not included.

### 2. Overlay, AI and capture

7. **Competitive Safe Mode is deliberately conservative.** It blocks unsafe game interaction and may hide the external overlay/Auto Coach while a game is foregrounded. Any per-game opt-in for a conventional external window must be separately assessed; never solve this with injection, game-memory reads or invasive hooks.
8. **Exclusive fullscreen capture is not guaranteed.** Documented GDI/BitBlt capture can return black frames for exclusive fullscreen or protected surfaces. Clearly report unavailable evidence instead of fabricating visual analysis.
9. **Overlay hotkey is fixed** (Ctrl+Shift+Space); a user-configurable hotkey editor is outstanding.
10. **Proactive coaching is periodic screenshot analysis, not event-driven coaching.** It is opt-in and throttled; lightweight triggers and per-game policy remain future work.
11. **Cloud AI routing is not a provider system yet.** The current path is Ollama-compatible. Per-task local/cloud selection, explicit consent, provider health and clear cloud-data controls remain outstanding.
12. **AI reliability needs broader acceptance tests.** Answers must distinguish parsed facts, screen observations and inference, include evidence/confidence, and decline to invent missing game context.

### 3. Audio, mouse and device profiles

13. **Audio Lab is a prototype.** It enumerates endpoints and analyzes a short Windows loopback capture. Headphone/channel validation, end-to-end latency tests, EQ and per-game audio profile switching remain incomplete.
14. **Mouse Lab is largely read-only.** It reads Windows pointer settings, measures observed Raw Input cadence and offers a manual eDPI calculator. Vendor DPI/profile read/write is only acceptable through documented supported APIs; do not imply Sensei Ten profile control without one.
15. **Game Profiles are not yet a unified automation system.** Audio, mouse, overlay and per-game preferences need a common profile model with preview, explicit permissions and rollback.

### 4. Platform, UX and reliability

16. **Notifications are incomplete.** Critical device/error notification policy and user controls need a real notification pipeline.
17. **Backup/restore is not implemented** for settings, profiles and statistics.
18. **Automated test coverage is insufficient.** Current CI performs source-level wiring/regression checks plus Release build/publish; unit, integration and end-to-end Windows scenario coverage remains a requirement.
19. **Performance budgets need measurement.** Capture CPU/RAM/GPU/disk impact at idle and during gameplay; expensive analysis must remain user-triggered or deferred until after a session.

## Recommended next implementation order

1. Finish Replay Intelligence usability: event timeline, filtering, event detail and clear separation between parsed facts and AI interpretation.
2. Improve Dota 2 match review with evidence-linked event explanations, useful map-backed context and cross-match pattern aggregation.
3. Add replay fixtures and automated parser/report regression tests before expanding game support.
4. Complete overlay reliability and configurable controls without weakening Competitive Safe Mode.
5. Implement the shared game-profile foundation, then audio/peripheral capabilities through documented APIs.
6. Add backup/restore, critical notifications and measured performance budgets.

## Security and evidence rules

- Competitive Safe Mode stays strict by default. Never add process injection, game-memory reads, input automation or undocumented hooks.
- Prefer documented Windows APIs, official game APIs and local replay-file parsing.
- Any external overlay/capture path must be assessed per game and clearly communicate compatibility limitations.
- Every AI conclusion must distinguish parsed facts from inference and expose uncertainty when evidence is incomplete.
- Deep replay analysis is always user-triggered. No heavy background analysis during gameplay.
- A feature is complete only when its full user scenario works and fails safely; a screen, button or successful compile is not acceptance.
