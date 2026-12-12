# VEZYX Gaming Suite — Visual system 0.17

## Product character

VEZYX Gaming Suite belongs to the same product family as the VEZYX VPN client. It inherits the deep midnight-blue foundation, vivid violet primary action and very sparing cyan telemetry accent. It is not a generic SaaS dashboard, RGB gaming launcher or storefront.

The interface should feel distinctive, composed and immediately legible. Use strong hierarchy, deliberate negative space, a few memorable shapes and restrained depth. Keep the slightly playful energy of the VEZYX identity without making the product childish.

## Color roles

| Role | Token | Value | Usage |
|---|---|---|---|
| Canvas | BackgroundBrush | #05081B | Main application background |
| Navigation | SidebarBrush | #080D24 | Navigation and shell zones |
| Work surface | PanelBrush | #0D1230 | Grouped working areas |
| Raised surface | PanelAltBrush | #171D42 | Selected or interactive regions |
| Divider | BorderBrush | #252B55 | Quiet separators, not decorative frames |
| Primary | AccentBrush | #694BF5 | Primary action, selected state, signature |
| Primary light | — | #A99AFF | Focus, small emphasis and active detail |
| Telemetry | AccentCyanBrush | #27C8E2 | Live metrics, charts and device signals |
| Text | TextBrush | #F0F1FF | Main labels and values |
| Secondary text | MutedBrush | #9299B5 | Explanations and metadata |
| Success | — | #54D6A4 | Confirmed running/ready states |
| Warning | — | #E5B45B | Caution and degraded states |
| Danger | — | #E06C75 | Errors and destructive actions |

Color is assigned by purpose, not by component type. Do not color every card, heading, border or chart with brand accents. The canvas should dominate; violet should identify the main action and selected state; cyan should be reserved for measured/live information.

## Composition

- One dominant subject per page. On Overview this is the current game/session, not a row of equally weighted KPI cards.
- Use scale, alignment, spacing and contrast before adding containers.
- Group related information with proximity and shared alignment. Prefer separators and open sections over nested rounded cards.
- A raised surface is justified only when it represents a distinct task or a coherent group of controls.
- Secondary measurements remain secondary. “Time in focus” is supporting context, not the headline metric.
- Charts must have a clear question, unit and time range. Use cyan for live telemetry and violet for primary activity series; avoid decorative gradients.
- History should read as a timeline or well-designed list, not an unstyled data dump.
- Preserve the existing seven-destination top navigation and its contextual navigation behavior.

## Shape and depth

- Use medium corner radii selectively for interactive controls and a few key surfaces.
- Avoid wrapping every text block and metric in its own rounded card.
- Use subtle edge accents, restrained shadows and local depth only on the primary action or selected surfaces.
- No glow, glass overload, neon gradients or generic “purple card grid” composition.
- Icons should be consistent in stroke weight and size. Where available, use the actual game/application icon rather than a generic emoji.

## Typography and density

- Segoe UI Variable / Segoe UI.
- Large, clear game/session titles; compact uppercase eyebrow labels only for metadata.
- Numeric values should be easy to compare and align consistently.
- Secondary text must remain readable at 100–200% Windows scaling.
- Avoid tiny all-caps labels as the only way to distinguish content.

## Overlay

The overlay is a glanceable in-game utility, not a miniature dashboard.

1. Game and session identity.
2. Current state and compact system context.
3. Empty question composer with a true placeholder.
4. Microphone selection by friendly device name.
5. One clear primary action row, one secondary voice/Auto Coach row.
6. Answer area with predictable follow-tail behavior.
7. Appearance controls kept out of the primary task flow.

Never prefill the user's question with instructional copy. Keep the composer calm and compact. Do not let controls compete with the answer.

## Accessibility and responsive behavior

- Keep contrast and keyboard focus visible.
- Scrollbars are slim, dark and theme-matched, with a visible thumb on hover.
- Test narrow window widths and 100%, 125%, 150% and 200% Windows scaling.
- Long game names, missing icons, no running process, no microphone, AI offline and permission errors must remain understandable.
- Avoid animation loops, background polling or expensive redraws introduced solely for visual effect.

## Functional preservation

This redesign is visual only. It must not change capture permissions, process detection, replay parsing, AI routing, Competitive Safe Mode, audio behavior or automation policy. Do not introduce game injection, memory reads or input automation.

## Shell and replay report refinement (0.17.1)

- The top shell and selected navigation state use the same violet / midnight palette as the rest of the product. Navigation structure is intentionally preserved.
- Replay report tabs use dark inactive surfaces and a violet selected state; no default light tab chrome.
- Replay KPI values use open, separated metric groups rather than independent rounded cards.
- Scrollbar Track binds Minimum, Maximum, Value, ViewportSize and Orientation so the thumb remains functional; horizontal bars receive their own thin geometry.
