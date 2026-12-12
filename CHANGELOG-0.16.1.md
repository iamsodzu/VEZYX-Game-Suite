# VEZYX Gaming Suite 0.16.1

## User interface and navigation

- Replaced the long 14-item sidebar with seven clear top-level destinations: Overview, Games, Replay & Analytics, Performance, Devices, AI Assistant and Settings.
- Added contextual secondary navigation. Related tools are grouped together and only shown after opening their section.
- Added Simple mode as the default. Expert mode reveals technical destinations such as Security Center, Hotkeys and Diagnostics.
- Added a short explanation under each page title so the purpose of the current screen is visible without opening it.
- Centralized page headings in the application shell and removed duplicate headings from individual view bodies.
- Kept the existing page implementations and navigation routes. This release reorganizes access to existing tools; it does not add or remove product functionality.
- Preserved the existing dark VEZYX visual system and the global overlay action.

## Validation

- GitHub Actions applied the navigation patch and the replay timeline patch successfully.
- Windows x64 Release build completed successfully.
- Self-contained Windows x64 publish and release verification completed successfully.
- Source packaging completed successfully.
- This is a source/CI validation. The updated interface still needs visual acceptance testing on the target Windows PC at common display scaling settings.
