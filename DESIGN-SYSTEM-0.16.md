# VEZYX Gaming Suite — UI system 0.16

## Product direction
A native Windows gaming utility, not a storefront or launcher. The interface should feel precise, quiet, fast and trustworthy: closer to Linear and high-quality Windows tooling than to RGB gaming dashboards. Information density is welcome; decoration is not.

## Visual foundations
- Dark graphite foundation: window background `#0B0E13`, primary surface `#111720`, elevated surface `#171F2B`, subtle border `#263140`.
- Primary accent: restrained indigo `#8175F5`; secondary signal cyan `#42C7D5`.
- Semantic colors are reserved for state: success `#49B987`, warning `#E5B45B`, danger `#E06C75`.
- Text: high-contrast cool white `#E8EDF5`, secondary `#9AA7B8`, disabled `#647184`.
- Use gradients only as a very subtle accent, never as large card backgrounds. Avoid glow, glass overload, oversized rounded cards and decorative charts.
- Use the platform-native Segoe UI family; maintain a clear type scale and readable numeric alignment.

## Layout and navigation
- Persistent left navigation with compact icon + label pairs; active destination has a clear accent rail and quiet background, not a large filled pill.
- Main content uses a single strong page title, short context line, then a small number of meaningful sections.
- Global top strip communicates app status, active game/session and AI runtime availability without dominating the page.
- Keep primary actions in consistent locations. Secondary actions belong in context menus or compact toolbars.
- Use flexible grids and minimum widths; no clipped labels, overlapping controls or horizontal overflow at common Windows scaling factors.

## Information architecture
1. Overview — current session, system health, recent activity and actionable alerts.
2. Performance & Hardware — live resource telemetry, history and per-game profiles.
3. Replay Intelligence — library, indexing state, match metadata, timeline and evidence-based report.
4. AI Intelligence — model/runtime selection, local/cloud status, model details and task controls.
5. Overlay & Audio — overlay behavior, push-to-talk, microphone and audio diagnostics.
6. Gaming Ecosystem — game detection, profiles, peripheral integrations.
7. Security Center — Competitive Safe Mode, permissions and explicit status of restricted capabilities.
8. Settings — grouped application, appearance, privacy and automation preferences.

## Component rules
- Prefer flat sections, separators and aligned rows over nesting cards inside cards.
- A card is justified only when it groups a distinct task or a coherent metric set.
- Buttons must look interactive: consistent height, clear hover/pressed/disabled states and meaningful labels.
- Toggles show both the setting and its current state; dangerous or anti-cheat-sensitive options require explanatory text.
- Charts must answer a question, label units and time ranges, and never imply unavailable precision.
- Empty, loading, offline, error and permission-denied states must each explain what happened and what the user can do.
- Every module can be disabled independently; automation defaults remain configurable.

## Overlay
- Compact, edge-docked, keyboard-accessible and optionally click-through only when explicitly enabled.
- Distinguish listening, processing, answering and unavailable states.
- Push-to-talk must show an unmistakable recording indicator and provide a stop/cancel route.
- Transparency, pinning and position controls must remain reachable without covering gameplay.
- Competitive Safe Mode must be visible and must prevent unsafe capture/input behaviors.

## Quality gates
- Verify at 100%, 125%, 150% and 200% Windows scaling.
- Verify keyboard navigation, focus visibility, high contrast and reduced motion.
- Check every long label, empty state, offline state and error state.
- Measure idle CPU/RAM and overlay impact; visuals must not introduce polling, animation loops or expensive redraws.
- Never ship mock metrics, fake device states or decorative controls without working behavior.
