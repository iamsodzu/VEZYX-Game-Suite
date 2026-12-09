# Windows build

The repository is being prepared for a reproducible Windows x64 build of VEZYX Gaming Suite 0.11.0.

## Triggering the build

1. Add the source archive `VEZYX-Gaming-Suite-0.11.0-buildfix-source.zip` to the repository root (or commit the extracted source tree).
2. Open the **Actions** tab.
3. Select **Build VEZYX Gaming Suite (Windows x64)** and run it, or let the workflow start after the source archive is pushed.
4. When the run completes successfully, open the run and download the artifact named `VEZYX-Gaming-Suite-0.11.0-win-x64`.

The workflow uses a Windows runner and .NET 10. It restores NuGet packages, builds Release, publishes a self-contained win-x64 application, and uploads the complete publish directory. The artifact is retained for 14 days.

A successful CI compile does not replace runtime testing on the target PC or in-game FPS/frametime A/B measurements.
