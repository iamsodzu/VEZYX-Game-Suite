# VEZYX Gaming Suite — full experience layout specification

Status: **approved by user; implementation in progress**.

Implementation checkpoint: the vertical shell and Overview workspace passed Windows x64 CI. The Replay Intelligence library/inspector workspace is implemented and awaiting its own CI validation.
Baseline: source audit in `REDESIGN-AUDIT.md`.
Reference: the user's VEZYX VPN visual identity — the luminous cyan/blue-to-violet V mark, deep navy field, crisp white typography and restrained electric-blue accents. Use this as a brand language, not as a glossy ad layout. Gaming Suite should be calmer, more precise and more information-dense.

## 1. New product experience

The application becomes a **gaming operations workspace**, not a tabbed dashboard.

- Navigation moves from the top strip to a left vertical rail with clear destinations and contextual child pages.
- A narrow global status bar carries only real app state: detected game/session, AI runtime readiness, Competitive Safe Mode and the Overlay command.
- Each destination receives its own composition. No universal stack of cards.
- Data is presented according to its job: activity as a chart/timeline, match events as a time ruler and table, hardware as an inventory, AI as a conversation, diagnostics as a health report, configuration as grouped controls.
- One strong focal region per page; secondary details stay quiet and accessible.
- Brand glow is used only for the signature mark and active/primary interaction. Cyan identifies measured/live telemetry. Violet identifies selection and primary action. Green/amber/red are reserved for real status.

## 2. Global shell specification

### Base desktop frame — 1440×900 DIP

```text
┌──────────────────────┬───────────────────────────────────────────────────────────────┐
│ VEZYX                │  CURRENT GAME / SESSION       AI STATUS   SAFE MODE   OVERLAY │
│ GAMING SUITE         ├───────────────────────────────────────────────────────────────┤
│                      │                                                               │
│ WORKSPACE            │  PAGE TITLE                                                   │
│  Overview            │  Short contextual description                                 │
│  Games               │                                                               │
│  Replay Intelligence │  PAGE-SPECIFIC WORKSPACE                                      │
│  Performance         │  (unique grid and hierarchy per destination)                  │
│  Devices             │                                                               │
│  AI Assistant        │                                                               │
│                      │                                                               │
│ CONTROL              │                                                               │
│  Settings            │                                                               │
│  └ Expert pages      │                                                               │
│                      │                                                               │
│                      │                                                               │
│  VEZYX LOCAL         │                                                               │
│  version / state     │                                                               │
└──────────────────────┴───────────────────────────────────────────────────────────────┘
```

- Left rail: 224 DIP at desktop, fixed; logo/identity 72 DIP high; navigation uses icon + readable label, not icons alone. Expert-only pages remain gated by the existing Expert mode state.
- Main area: fills remaining width; 30 DIP outer horizontal inset, 24 DIP top inset; page title occupies a compact 68–76 DIP band.
- Global status strip: 42 DIP high. Shows actual state only; no fabricated green “connected” status. If no game is detected, say so. If Ollama is unavailable, show unavailable.
- Overlay action is always reachable from the global strip.
- Main page content scrolls vertically. Horizontal scrolling is not used for primary layouts.
- Navigation remains keyboard accessible with visible focus and selected state.
- Do not use a card around every region. Use alignment, spacing, rules and background planes; reserve filled surfaces for task boundaries and selected/interactive regions.

### Responsive contracts

| Available window width (DIP) | Shell behavior | Page behavior |
|---|---|---|
| ≥ 1280 | 224 DIP rail with icon + text | Full page-specific multi-column compositions. |
| 1080–1279 | 196 DIP rail; compact global status labels | Keep primary 2-column layouts; collapse tertiary inspector panes below the main task. |
| 900–1079 | 72 DIP icon rail with tooltips and accessible names | Single-column flow for secondary panels; keep primary action and current selection visible. |
| Height < 720 | Header bands tighten; no fixed-height content regions except bounded overlays/previews | Scroll within the page; no clipped bottom actions. |

- Keep the existing 900×640 DIP minimum initially; adjust only if real tests show a justified new minimum.
- Use size-aware Grid definitions and shared layout breakpoints, not hard-coded pixel offsets scattered across views.
- Test 100%, 125%, 150% and 200% Windows scaling, plus minimum-size and wide-window layouts.
- Long localized strings, missing icons, unavailable devices, empty histories and model errors must wrap or reflow without overlap.

## 3. Page layouts

### 3.1 Overview — live command surface

**Purpose:** answer “what is happening now?” first, then “what has happened recently?”

Desktop grid: 12 columns, 8/4 split in the first band, 7/5 split in the second.

1. **Live game stage (8 columns, 210–240 DIP high):** current game name as the largest text; process and start time below; if no game is detected, a clear quiet waiting state. Concurrent process count is shown only when actually greater than one. A small live indicator sits beside the state, not as a decorative card.
2. **System/VEZYX status rail (4 columns):** compact rows for AI/Ollama readiness, session tracking, capture state and Competitive Safe Mode. Values come from existing services/settings; no new probes.
3. **Activity analysis (7 columns, 250–290 DIP):** title + existing 7/30/all-time period control; activity chart occupies the area. Keep unit and date range visible. Chart is not enclosed in a large card.
4. **Recent sessions (5 columns):** vertical compact session list using actual GameSession data: game, date/time, duration and CPU average. If there are many rows, the region scrolls internally; game filter remains in its header.
5. Existing session/game/active-time totals move into a slim metric line between the live stage and analysis. The active-input estimate retains its explicit caveat/tooltip.
6. AI status refresh remains available beside its status row.

At widths below 1080, the status rail moves below the live stage; chart and recent sessions become full-width stacked regions.

### 3.2 Games — profile workbench

Desktop: left selector 260 DIP; right detail workspace fills the rest.

- Left: vertical list of the six existing profiles. Each row is a game name and existing profile glyph/monogram. No invented cover art.
- Right header: selected game name, actual running/not-running state, process name and session start time. If the current detected game does not match the selected profile, clearly show “not running”.
- Main body: existing recommendation text is split into readable checklist paragraphs without changing the advice. It remains informational, not editable.
- Bottom safety note: manual-only configuration and anti-cheat policy, visually separated from the recommendations.
- “Refresh status” stays adjacent to the live state.

At compact width, selector becomes a horizontal scrollable list above the profile detail; recommendations remain one column.

### 3.3 Replay Intelligence Center — library + investigation workspace

This page gets the most substantial information-architecture change.

Desktop: full-height split workspace inside the page content, 38% library / 62% selected match inspector (minimum 390/620 DIP).

- **Top command row:** title, game filter, search, type filter, “Refresh library” and “Add folder”. Controls stay in one clear filter/command band; wrap only at compact widths.
- **Library pane:** installed-game/replay-root discovery summary; sortable table/list with game, name/map, result, duration, added date, size and analysis status. Selection is persistent and obvious. Empty library state explains manual folder selection.
- **Inspector pane, no selection:** contextual empty state explaining that a replay must be selected. No fake sample match.
- **Inspector pane, selected replay:** selected filename/map, game, size, date, result/status and full path; primary actions “Full match analysis” and “AI review”. The parser action is enabled only for actual demo files.
- **Report state:** after parsing, the inspector changes into the report workspace with the existing ReplayReportView; library remains available in a narrower left pane so the user can choose another match.
- **AI result:** evidence review is a distinct report section with its own loading/error/complete state and preserved local-save behavior.
- **Advanced tools:** video analysis and CS2 collision assets live in a clearly labeled secondary tools drawer/section, not interleaved with the main library. Preserve video path picker, FFmpeg path, vision model picker, analysis action and collision folder picker.
- **Model selection:** text model is visible near AI review; vision model appears only in video analysis tools. Both retain full catalog/runtime/download behavior.

At 1080–1279, inspector becomes full width below the library selection. At 900–1079, library occupies the page until a row is selected, then a back-to-library navigation affordance returns to it. Do not create a new parser or scrubber.

### 3.4 Replay Report — match analysis canvas

- Header: game, match identity/title and subtitle; no generic dashboard heading.
- First data band: open KPI groups, aligned on a common baseline, only for values present in parsed JSON.
- Tabs remain a report navigation control, restyled as a slim text/underline tab strip rather than large pills.
- Timeline tab: horizontal time ruler with event markers, category filter, untimed-event count, event table and selected-event details. State explicitly that it does not seek the game client.
- Players/scoreboard: structured table with numeric values kept numeric and sortable.
- Insights: parsed facts and AI interpretation must remain visually distinct; do not relabel AI inference as parser facts.
- Dota: preserve economy chart and all existing metric/event tables.
- CS2: preserve position plot and event/scoreboard tables; do not present world coordinates as a radar/map.
- Raw data remains accessible as a secondary tab, not the default report.
- Missing fields produce concise “not present in this replay” states, never zero-filled metrics.

### 3.5 Insights & Evidence — post-session analysis desk

Desktop: 4-column tool index / 8-column output report.

- Left tool index: Gaming DNA, Gaming Autopsy, Resource Negotiator, Causal Lab, System Snapshot, Change Detective, Evidence Pack. Each action retains its current label and handler.
- Right output: one report surface with a clear title corresponding to the selected action; progress/error/completed text is preserved.
- Model picker is located in a compact “AI model” context band at the top of the tool index, not as an unrelated full-width card.
- Causal Lab carries its descriptive-correlation disclaimer directly beside the result.
- Snapshot comparison and Evidence Pack retain local paths and the privacy warning.
- Do not add a session trend chart here unless the current source provides typed time-series data for it. The current view's data actions and output are the scope.

Compact: tool index becomes a horizontal action strip; output takes full width.

### 3.6 Performance Lab — telemetry bench

Desktop: 6/6 split.

- Left: current CPU/RAM/GPU snapshot as labeled measurements; manual refresh is in the section header. Unsupported providers remain explicitly unavailable.
- Right: PresentMon capture setup: detected/selected executable path, browse action, 20-second capture action, Competitive Safe Mode gate and explanatory ETW note.
- Bottom full-width result region: raw measurement output with a clear “latest capture” label and status. Keep output scrollable and copyable if currently supported; do not add unimplemented export actions.
- Sampling is explicitly user-triggered. No live chart or invented FPS series is added.

### 3.7 My Setup — device inventory

- Header row: scan action, last scan/current loading state.
- Main area: wide inventory report with device groups as returned by DeviceInventoryService. Until the service returns typed groups, preserve the original text report in a readable monospaced/structured report surface rather than parsing it speculatively.
- Side note: Windows may expose generic HID entries; exact DPI/profile information is only available through supported vendor APIs.
- Initial page-load scan remains; manual rescan remains.
- At compact width, report fills the content width and avoids side-by-side clipping.

### 3.8 Audio Lab — listening analysis station

Desktop: 4/8 split.

- Left column: current Windows input/output endpoint report and refresh action; selected game context.
- Right column: 12-second capture workflow, with one dominant capture action and measured-feature result. Show the actual 12-second capture state; do not invent a waveform or event positions.
- After capture: AI interpretation controls become the next step — existing endpoint, text model, editable question and “Explain with AI”. Keep model download/runtime controls accessible through ModelPickerControl.
- Result area distinguishes measured acoustic features from model interpretation.
- Keep limitations visible: loopback is the mixed Windows output; YAMNet labels are generic; stereo features do not determine exact enemy location/distance.
- Compact: endpoint report moves above the capture station; all actions remain full width.

### 3.9 Mouse Lab — input measurement bench

Desktop: asymmetric 7/5 split.

- Main left: polling-rate test with a clear 10-second instruction/countdown state and actual result; game-foreground safety block is prominent.
- Right: eDPI calculator with DPI and sensitivity inputs and calculated output. Preserve invariant-culture numeric validation.
- Bottom: Windows pointer settings report and device inventory as separate collapsible report sections, each with its own refresh.
- Keep caveats about Raw Input measured cadence vs advertised polling and unavailable vendor DPI APIs.
- No control should imply that VEZYX can write Sensei Ten/SteelSeries profiles.

### 3.10 Gaming Intelligence — assistant workspace

Desktop: 7/5 split.

- Main 7 columns: live game/session context at top; chat transcript as the largest region; composer anchored below with multiline input and send action.
- Context rail 5 columns: selected game context, vision/text model pickers and existing one-shot tools:
  - screenshot capture + preview + analysis question;
  - stats analysis;
  - 12-second audio analysis + audio question.
- Results for screenshot/stat/audio remain in a dedicated result surface and do not overwrite the chat transcript.
- Current in-memory chat history limit and current model routing remain unchanged.
- The screenshot action retains hide/restore window, foreground-process check and local capture file behavior.
- Clearly separate chat text requests (no screenshot) from screenshot analysis (image sent to local vision model).
- Compact: context rail becomes a collapsible “Analysis tools” section below the chat; composer remains visible.

### 3.11 AI Manager — local model control room

- Top full-width connection strip: Ollama endpoint, check action, actual version/reachability/model count.
- Two equal model workspaces below:
  - Vision model: catalog/model selection, capability description, hardware tradeoffs, installed state, runtime start if needed, download/cancel/progress/refresh.
  - Text model: same functions and separate task description.
- Bottom test bench: text test and vision test actions; image preview appears only after an actual capture; test result is clearly associated with its model.
- No fabricated RAM/VRAM usage; show catalog estimates and caveats only as currently supplied by ModelInfo.
- Keep model download cancellation and progress visible at all widths.

### 3.12 Settings — preference control center

- Main settings navigation becomes a left vertical group index; selected group occupies the right workspace.
- Groups:
  1. **Background & history:** session tracking toggle and explanatory sampling cadence.
  2. **Capture & privacy:** automatic 30-second screenshots, Safe Mode dependency, local storage/privacy note.
  3. **Installation:** local AI setup and additional game tools setup actions.
  4. **Windows startup:** startup toggle and actual status/error.
  5. **Overlay:** fixed hotkey and exclusive-fullscreen caveat.
  6. **Network & AI privacy:** local vs remote Ollama endpoint disclosure.
- Preserve Simple/Expert mode; Expert pages remain available only when current expert mode is enabled.
- Use inline status feedback adjacent to each control; no unrelated cards.

### 3.13 Security Center — safety posture

- Large left status area: Competitive Safe Mode ON/OFF using actual persisted setting; one primary toggle.
- Right: behavior matrix for effects that already exist: automatic captures, Auto Coach, PresentMon and overlay-over-game suppression. Each row shows actual effect of the current mode.
- Lower policy section: prohibited techniques and anti-cheat compatibility warning.
- Toggling Safe Mode must preserve existing side effects (including disabling AutoCapture when enabled); do not change defaults or policy.

### 3.14 Hotkeys — shortcut reference

- One clear keyboard composition centered in the content: Ctrl + Shift + Space rendered as individual keycaps.
- Beside/below: current action “show/hide Overlay”, registration note and conflict explanation.
- Second section: explain the existing Overlay actions (screenshot analysis vs text question) without presenting them as keyboard shortcuts.
- No fake shortcut editor or macro UI; the global shortcut remains fixed.

### 3.15 Diagnostics — system health report

- Header: “Run checks” and “Collect system report” as two explicit actions; both on-demand.
- Main report: component rows in the order actually checked (Ollama, PowerShell, WMI/inventory, GPU telemetry, capture, PresentMon, FFmpeg, Dota parser, YAMNet, current game) with returned status/message.
- Detail/console pane: full original diagnostic text, selectable and scrollable.
- Loading and error states must not resemble success. Missing optional tools remain “missing”, not errors where the existing checker treats them as optional.
- No periodic health polling.

## 4. Overlay — independent compact experience

Overlay is redesigned as a floating assistant, not a scaled-down main window.

Target default footprint: approximately 420×520 DIP, resizable; minimum remains content-safe and compact mode remains supported.

1. **Top bar (36 DIP):** VEZYX identity, actual game name/state, compact/pin/hide controls.
2. **Session strip (52–64 DIP):** start time and available CPU/RAM session metrics, no empty labels.
3. **Answer stage (flexible, dominant):** latest assistant answer, clear loading/error state, scroll-follow behavior; this is the largest visual area.
4. **Composer dock (90–110 DIP):** true placeholder, multiline question, microphone selector and refresh; text question remains separate from screenshot analysis.
5. **Action row:** Screenshot analysis is primary; text send and hold-to-talk are secondary; Auto Coach state is visible but not visually dominant.
6. **Appearance:** opacity remains available in a small appearance popover/expander, not in the primary task flow.
7. **Compact mode:** collapses to a narrow game/session status bar and preserves pin/hide behavior.
8. **Safety:** Competitive Safe Mode still hides the Overlay over a foreground supported game and stops Auto Coach; do not bypass the external-window model or add hooks/injection.
9. **Lifecycle:** preserve 5-second status refresh, 60-second Auto Coach cadence, microphone refresh, voice release/capture timeout, answer auto-scroll and window restore behavior.

## 5. Shared visual language

- Base canvas: deep navy near-black, consistent with VPN identity. Avoid flat black and avoid turning every surface into a purple panel.
- Signature: a clean cyan → electric blue → violet V mark; use the actual brand asset if available in the source/library. Do not substitute generated text art or generic emoji.
- Primary action: violet/blue with restrained gradient only on a small number of high-value actions.
- Telemetry: cyan for actual measurements/live data.
- Text: high-contrast cool white; secondary text blue-gray; minimum readable secondary size at 100–200% scaling.
- Shape: crisp rectangular geometry with modest radii only where interaction needs it. No universal rounded-card grid, glass panels or neon glow around every control.
- Typography: Segoe UI Variable / Segoe UI; strong numeric alignment; titles 24–30 DIP, body 13–15 DIP, metadata 11–12 DIP (subject to 200% scaling validation).
- Status colors have semantic meaning only. No green “healthy” decoration without a confirmed healthy state.
- Motion is limited to short state transitions; no continuous animation or polling added for visual effect.
- Focus, hover, pressed, disabled, busy, selected, empty and error states are specified for every interactive control.

## 6. Implementation sequence after approval

1. Shell and shared primitives: new navigation, status strip, responsive host and design tokens.
2. Overview: first complete page; build, inspect and verify before moving on.
3. Games and Performance.
4. Devices: My Setup, Audio Lab, Mouse Lab.
5. AI: Gaming Intelligence and AI Manager.
6. Replay: library workspace, Replay Report, Insights.
7. Settings, Security Center, Hotkeys, Diagnostics.
8. Overlay last as its own window, then integration regression.
9. Each milestone gets a focused commit and CI build. Do not move to the next page if the current one has a compile or known layout regression.

## 7. Acceptance matrix

| Test | Required result |
|---|---|
| Build | Restore, Release build, win-x64 publish and source package succeed. |
| Page inventory | Every existing destination and Replay Report remains reachable. |
| Functional preservation | Every action listed in the source audit still calls the same underlying operation and persists the same settings. |
| Empty/unavailable states | No game, no sessions, no replays, no microphone, Ollama offline, missing optional tools and unsupported telemetry are explicit and non-fabricated. |
| Layout | No overlap, clipped text, hidden controls or unintended horizontal scrolling at min/wide window sizes. |
| DPI | 100%, 125%, 150%, 200%. |
| Keyboard | Navigation, focus, tab order, buttons and text inputs remain usable. |
| Overlay | Resize, compact, pin, hide/show, transparency, voice hold/release, answer follow-tail, Safe Mode suppression and game foreground behavior. |
| Performance | No new timers, polling, GPU work or heavy background scans introduced by the redesign. |
| Visual evidence | Actual Windows runtime screenshots for each destination and Overlay; if unavailable, mark unverified. |
| Anti-cheat | No injection, hooks, memory access, traffic interception, input emulation or policy weakening. |

## 8. Approval checkpoint

This specification is the design proposal. No feature code has been changed yet. Once the user approves the composition, implementation begins on the isolated redesign branch. If a page's real data model cannot support a visual element, that element is omitted rather than simulated.
