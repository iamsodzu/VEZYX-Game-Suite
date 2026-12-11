# VEZYX Gaming Suite — Product Requirements

This document records the user's consolidated answers to the 45-question product interview. It is the product baseline for implementation and acceptance testing, not a promise that every capability is already implemented.

## Product direction

VEZYX is a configurable, hybrid gaming suite: a lightweight background companion, an on-demand toolset, and a full control panel. Features must be independently configurable and disableable. Default behavior is automated where useful, with per-feature controls.

The user's PC is the first target; architecture should remain portable to other configurations.

## Intended daily workflow

1. VEZYX may start with Windows when the user enables that option. It initializes lightweight local services and detects multiple game processes and relevant companion applications.
2. It displays detected games but does not automatically navigate to another section or take control away from the user.
3. During play, the user opens/pins the configurable overlay with a hotkey. The overlay can show a dense but configurable set of system/game metrics.
4. The AI answers questions on demand. Proactive coaching is available as an opt-in per-game/per-feature mode, uses push-to-talk for voice input, and reports confidence when evidence is incomplete.
5. The app records lightweight session metrics. Deep replay analysis is never started automatically: the user explicitly selects a replay and starts analysis.
6. After a match, the user gets an evidence-based report, event timeline, recurring-pattern analysis and long-term progress tracking.


## Performance, AI and privacy

- Gaming performance has priority over background intelligence. During gameplay the application must remain practically unnoticeable; expensive work is deferred until after a session.
- AI is hybrid: local Ollama models by default, cloud models when needed and explicitly permitted. Model choice is configurable per task.
- AI should answer questions and be capable of coaching, but continuous analysis is not the default. Proactive coaching must be opt-in and independently configurable per game/feature. Use lightweight event-driven triggers where possible.
- Voice interaction uses push-to-talk.
- AI may use safe available sources with explicit per-source permissions. It may show hypotheses with confidence/uncertainty rather than presenting guesses as facts.
- User-selected data may be sent to cloud services under transparent privacy controls. Keep local data local unless the user enables sharing.
- No unnecessary telemetry or heavy background work. Provide backups and restore for settings, profiles and statistics.

## Game detection and sessions

- Support a broad range of games, including games without dedicated integrations.
- Detect running games and multiple relevant processes, but only display detections; do not automatically change the selected UI context.
- Maintain a full session history with dates, durations, game identity, results where available and performance metrics.
- Game-specific analytics should be evidence-based. Generic process detection must not be presented as deep game understanding when no parser, replay format or supported API exists.

## Overlay and interaction

- Open the overlay with a configurable hotkey; allow pinning above other windows.
- Support exclusive fullscreen as a target scenario, but never compromise Competitive Safe Mode to force an overlay. A conventional topmost window may not appear over true exclusive fullscreen; validate each rendering approach and clearly report limitations rather than adding injection or hooks.
- Overlay content is highly configurable: system metrics, network, AI status, game context and hints can be shown or hidden. Position, size, transparency, pinning and per-game profiles are configurable.
- AI can answer questions and offer useful coaching suggestions, but proactive work must obey performance limits and the user's per-feature settings.

## Replay Intelligence Center — first full-release priority

- Deep match analysis with strengths, mistakes, recommendations and long-term player development.
- Detect and index replay files efficiently; avoid continuous expensive scans. New replay analysis is started manually, never automatically.
- Provide event timeline with navigable key moments.
- Compare matches, detect recurring patterns and track progress over time.
- Explain causes and alternative decisions, not only raw statistics.
- Show confidence and evidence for AI-generated interpretations. Distinguish parsed match facts from AI inference.
- Prioritize Replay Intelligence Center and match analytics for the first full release. Other suite areas remain part of the unified product plan and should be implemented incrementally.

## Audio and peripherals

- Audio & Peripherals includes headphone/channel tests, latency checks, EQ, game profiles and spatial-positioning evaluation.
- Audio profile automation is configurable per game and can be disabled or require confirmation.
- Integrate with SteelSeries GG and other peripheral software for full control only where supported, documented and safe. Read-only diagnostics are acceptable fallbacks.
- Mouse tools cover DPI, polling rate, Windows acceleration, sensitivity, latency/stability diagnostics and game profiles.
- Do not use unsupported driver tricks or interfere with anti-cheat protected processes.

## Performance and security

- During gameplay, minimize CPU, GPU, memory, disk and network use.
- Provide configurable load thresholds and exclusions; pause or defer expensive work when thresholds are exceeded.
- Competitive Safe Mode is strict: no process injection, hooks, game-memory reading or other intrusive game-process techniques.
- Prefer documented Windows APIs, official game APIs and replay-file parsing. Keep permissions visible and revocable.

## Interface and notifications

- Professional dark minimalism; avoid excessive cards, borders and visual clutter.
- Main navigation uses top tabs. Startup opens a dashboard showing system, game-detection and module status.
- Provide Simple and Expert settings modes.
- Only critical errors and device problems generate system notifications; AI coaching is handled separately through the configured overlay interaction.
- Allow extensive customization: module visibility/order, hotkeys, scale and themes.

## Acceptance principles

1. A feature is not complete because it has a screen or a button; its full user scenario must work and fail safely.
2. Every capability must state its data source, permission, performance cost and supported-game scope.
3. No fabricated game facts. If evidence is unavailable, say so and show uncertainty.
4. Manual replay analysis must remain manual.
5. Every release build must have a unique patch version in project metadata and artifact names.
6. Keep commits small and frequent; validate both compilation and feature behavior. CI compilation alone is not functional acceptance.
