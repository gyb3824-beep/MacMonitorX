# Project Progress

## Current Status

Phase 2 verified: system monitor modules build and pass portable checks.

## Completed

- Created local Git repository for `MacMonitorX`.
- Chosen Swift Package Manager with SwiftUI `MenuBarExtra`.
- Created initial project directory layout.
- Added a Swift Package executable target, a core library target, and a standard-library check target.
- Verified the scaffold with `swift build && swift run MacMonitorXChecks`.
- Added local CPU, memory, disk, network, and process sampling.
- Added a SwiftUI `MenuBarExtra` label and dashboard window.
- Verified Phase 1 with `swift build && swift run MacMonitorXChecks`.
- Added `SystemMonitorService` as the monitor aggregation boundary.
- Added portable checks for CPU, memory, disk, network, process, and snapshot invariants.
- Verified Phase 2 with `swift build && swift run MacMonitorXChecks`.

## Known Issues

- Full `xcodebuild` is unavailable because the active developer directory is Command Line Tools, not full Xcode. Use `swift build` in this environment.
- GitHub CLI `gh` is not installed, so repository creation/push will require a remote URL or another authenticated method later.
- This toolchain does not expose `XCTest` or Swift `Testing`, so the project uses `MacMonitorXChecks` as a portable executable check target.
- Network rate is zero on the first sample because it needs a previous byte counter sample.

## Last Successful Command

```bash
swift build && swift run MacMonitorXChecks
```

## Latest Commit

Pending Phase 2 commit. Previous recorded commit: `9756e96` - `feat: initial menu bar MVP`
