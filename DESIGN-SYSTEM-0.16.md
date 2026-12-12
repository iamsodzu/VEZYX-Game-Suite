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
- Seven top-level destinations replace the long list of individual tools: Overview, Games, Replay & Analytics, Performance, Devices, AI Assistant and Settings.
- A contextual secondary row appears only when the selected area contains multiple pages. Keep related tools together instead of exposing every destination at once.
- Simple mode is the default. Expert mode reveals technical destinations such as diagnostics and hotkeys without removing or disabling their underlying capabilities.
- The application shell owns one page title and one short explanatory line. Page bodies must not repeat the same heading.
- The global header keeps app identity, local/AI status, the expert-mode switch and the overlay action in predictable positions.
- Use horizontal scrolling for navigation at narrow widths; never shrink labels until they become unreadable. Keep primary actions in consistent locations.

## Information architecture
1. Overview — current session, system health and recent activity.
2. Games — per-game profiles and preferences.
3. Replay & Analytics — replay library, match reports, timeline and session history.
4. Performance — resource telemetry and per-game performance history.
5. Devices — hardware inventory, audio and mouse diagnostics.
6. AI Assistant — chat, model/runtime selection and task controls.
7. Settings — general preferences; expert mode additionally exposes Security Center, Hotkeys and Diagnostics.

Overlay access remains a global action in the header and through its hotkey.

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
