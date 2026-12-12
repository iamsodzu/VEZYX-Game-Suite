# VEZYX Gaming Suite — redesign source audit

Audit baseline: `main` at `6fd0614b7ccb13669b7d0f442dd5c4b6a3ae5c1f` (0.17.1), source artifact produced by successful Windows x64 CI run `48981130543`.
Working branch: `redesign/full-experience-2026-12`.
Scope: UI/UX and presentation only. No new product capabilities.

## 1. Source and build topology

- WPF / .NET 10 application. The main shell is `MainWindow.xaml`; feature-page layouts are built imperatively in C# rather than separate XAML page files.
- The repository stores a versioned source ZIP plus ordered patch payloads. CI expands the archive, applies the patch chain, runs source checks, restores, builds Release, publishes self-contained win-x64 and packages the patched source.
- The latest main build passed restore, Release build, publish, version verification and source packaging. This is compile/package evidence only; it is not runtime visual validation.
- A fresh isolated branch was created from current `main`; no existing redesign branch was reused or overwritten.
- The current source archive was retrieved from the latest successful CI artifact and inspected locally. It contains 52 C#/XAML files, including 14 destination views, a replay report view, a reusable model picker, the shell, and 27 service/model/support files.

## 2. Current shell and repeated UX patterns

### Shell
- 7 top-level horizontal destinations: Overview, Games, Replay, Performance, Devices, AI, Settings.
- Contextual horizontal sub-navigation reveals 14 destination pages; Expert mode exposes Security Center, Hotkeys and Diagnostics.
- Page title/description live in the shell. A separate content ScrollViewer hosts each page.
- Current minimum window size is 900×640 DIP; default is 1460×900.
- The content host is a vertically stacked page with a maximum width of 1320 DIP.
- The shell is recognizable as a conventional top-tab dashboard. Its navigation, title bands and repeated page-body structure are the primary redesign targets.

### Repeated patterns to remove as a layout system (not merely restyle)
- `ViewFactory.Page` returns the same vertical StackPanel for every destination.
- `ViewFactory.Card` and `Section` encourage repeated bordered/card-like blocks and a long vertical reading order.
- Many pages place explanatory card → controls → large text output → explanatory note in the same sequence.
- Similar settings and status information is repeated across AI Manager, Gaming Intelligence, Audio, Replay Lab, Settings and Overlay.
- Device inventory is independently exposed in My Setup and Mouse Lab; Audio has a separate endpoint list. These are distinct workflows/data sources and must remain accessible, but their presentation and terminology should be consistent.
- Local Ollama endpoint/model selection is repeated in several workflows. The controls must remain contextually available; this redesign must not silently remove or change model selection, runtime start, download, cancel, progress or refresh behavior.
- Replay Lab's selected replay, report, AI review and video analysis currently live in one long page. The new design must make the selected item and report relationship explicit without dropping any of these actions.

## 3. Destination-by-destination functional inventory

| Destination | Existing data / actions that must remain |
|---|---|
| Overview | Current supported game/process; current and concurrent sessions; foreground/background/active-input estimates; session count, total playtime, games, activity estimate; 7/30/all-time period selector; activity chart; game filter; recent sessions table; CPU average; AI/Ollama/model readiness refresh. |
| Game Profiles | Six existing game profiles (CS2, Dota 2, PUBG, Rust, Escape from Tarkov, War Dogs); selected-game recommendations; live process match; start state, start time, foreground duration, CPU and RAM details; manual status refresh; explicit manual-only / anti-cheat safety note. |
| Replay Lab / Replay Intelligence Center | Game filter; text search; file-type filter; manual refresh/index scan; add custom replay folder; installed-game/replay-root discovery; indexed replay table; selection and file metadata/path; Dota 2 / CS2 parser selection; full replay parse; persisted JSON report and metadata update; AI review and saved text output; text model selector; video file selection and analysis; FFmpeg selection; vision model selector; optional CS2 collision-assets folder. |
| Replay Report | Match title/subtitle; KPIs; player grid; insights; event timeline and category filter; event table and selected-event details; untimed-event count; event-category tabs; metric tables; Dota economy chart; CS2 position plot; raw JSON view. Timeline is not a game-client scrubber. |
| Insights & Evidence | Gaming DNA; Gaming Autopsy of latest session; Resource Negotiator using sessions, telemetry and device inventory; Causal Lab descriptive summary; system snapshot save; Change Detective comparison of latest snapshots; Evidence Pack JSON export; local AI model selector; report output. |
| Performance Lab | Current CPU/RAM/GPU telemetry snapshot and manual refresh; PresentMon path discovery/browse; 20-second FPS/frametime ETW capture; Competitive Safe Mode gate; status and raw measurement output. |
| My Setup | Device inventory scan on page load and manual refresh; Windows-published audio, mouse, keyboard, HID and monitor inventory; read-only capability/limitations note. |
| Audio Lab | Windows input/output endpoint list and refresh; 12-second system loopback feature capture; game context selector; acoustic feature summary; local text model selector and Ollama endpoint; AI interpretation; user-editable analysis question; explicit limits of YAMNet/loopback/stereo inference. |
| Mouse Lab | 10-second Raw Input polling-rate measurement with game-foreground safety check; Windows pointer settings report and refresh; device inventory and refresh; manual DPI × sensitivity eDPI calculator; caveats on observed polling and vendor APIs. |
| Gaming Intelligence | Live game/session state and aggregate session summary; refresh; local text chat with bounded in-memory history; game context selector; editable screenshot-analysis question; manual foreground screenshot capture, local save and preview; stats analysis; 12-second audio-event analysis and question; vision/text model selectors; Ollama endpoint; result output; safe-use/anti-cheat limitations. |
| AI Manager | Ollama endpoint edit/save/check; runtime reachability/version; installed model list; separate vision and text model pickers; catalog descriptions and hardware tradeoffs; runtime start; model download/cancel/progress; model refresh; actual text-model test; foreground image capture/preview and vision-model test. |
| Settings | Local storage/privacy explanation; session tracking toggle; optional 30-second foreground-game screenshots toggle and status; Competitive Safe Mode interaction; local AI setup launch; additional game-tools setup launch; Windows startup toggle/status; overlay hotkey/compatibility explanation; remote Ollama endpoint privacy disclosure. |
| Security Center | Competitive Safe Mode toggle; enable/disable side effects; safe/extended state explanation; prohibited interaction policy; anti-cheat compatibility caveat. |
| Hotkeys | Fixed Ctrl+Shift+Space global overlay hotkey; overlay screenshot-vs-text action explanation; explicit statement that macro/input automation is not provided. |
| Diagnostics | On-demand component check: Ollama/version/models, PowerShell, WMI/device inventory, GPU telemetry, foreground capture, PresentMon, FFmpeg, Dota parser, YAMNet and current game; on-demand system report; diagnostic text output. |
| Overlay | Separate borderless resizable topmost window; hide/show; compact mode; pin/unpin; opacity slider persisted to settings; detected game/session/CPU/RAM status; microphone enumeration/selection/refresh; screenshot analysis; text question; hold-to-talk capture/recognition; opt-in Auto Coach; Competitive Safe Mode suppression; answer area with follow-tail behavior; 5-second status refresh and 60-second coach cadence. |

## 4. Structural UX issues confirmed in source

1. **One composition for nearly every page.** The page factory creates a vertical StackPanel and pages append controls in sequence. This causes materially different jobs (chat, replay investigation, hardware test, settings) to read like the same form.
2. **Content hierarchy is weak.** Page title and description are global, but within a page, explanatory copy often competes with the action, result and actual data.
3. **Results are frequently presented as large text boxes.** Diagnostics, telemetry, device inventory, AI output and mouse settings use similar text surfaces despite different information types.
4. **The Replay Lab has an overloaded single-column flow.** Library, filters, table, parse actions, model controls, report, AI report, video tools and collision settings all compete in one vertical scroll.
5. **AI setup is repeated in multiple destinations.** Model selection must remain contextual, but its layout, endpoint status and state language should be shared.
6. **Static recommendations and live state are mixed.** Game Profiles combines a static recommendation string with dynamic game/session status in one hero block.
7. **Overlay is a miniature form, not a glanceable companion.** The answer, question, microphone, four actions, appearance expander and game state compete for the same vertical area.
8. **Responsive behavior is partial.** Overview has one width-based metric-grid switch and the shell adjusts margins, but the page layouts mostly rely on fixed widths/minimums and WrapPanels. There is no consistent compact-width composition contract.
9. **Some page functions are intentionally read-only or informational.** Game Profiles recommendations, Hotkeys and parts of Settings are not editable controls; the redesign must not imply capabilities that do not exist.
10. **Data availability is uneven.** Some destinations have typed models and tables; others return diagnostic text. Do not invent charts, percentages, device properties or game metadata to make the new layouts look populated.

## 5. Runtime and safety constraints

- Competitive Safe Mode remains conservative by default. Preserve all gates and side effects exactly.
- No DLL injection, hooks, game-memory reads/writes, traffic interception, input emulation, macros or driver substitution.
- Keep expensive work user-triggered or deferred; do not add background polling, animations or redraw loops for visual effect.
- Preserve all current file paths, settings persistence, service calls, model routing, capture policy, parser behavior and event subscription/unsubscription lifecycle.
- WPF runtime screenshots, real DPI checks and in-game Overlay checks have not been performed in this environment. A passing GitHub Actions build is not evidence that these checks passed.

## 6. Proposed implementation boundaries (after layout approval)

- Rebuild the shell in `MainWindow.xaml` and its navigation composition in `MainWindow.xaml.cs`.
- Replace the generic page/card-only assumptions in `ViewFactory` with reusable layout primitives for split workspaces, page headers, open metric groups, status rows, filter bars, result panes and empty/error/loading states.
- Recompose each view individually. Preserve its existing service/model calls and handlers; move controls rather than replacing them with placeholders.
- Redesign `ModelPickerControl` as a reusable selection/detail/download workspace without changing its catalog or download/runtime behavior.
- Recompose `ReplayReportView` and `OverlayWindow` independently; neither is covered by a shell-only refresh.
- Keep service and model layers unchanged unless a view-binding issue is proven to be a presentation-only defect and can be fixed without changing product behavior.
