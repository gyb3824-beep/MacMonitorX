# MacMonitorX Architecture

MacMonitorX is a privacy-first macOS menu bar monitor for developers, AI builders, and Mac power users. It uses Swift and SwiftUI, targets macOS 14 or newer, and favors Apple platform APIs over third-party dependencies.

## Product Shape

MacMonitorX runs as a menu bar app using `MenuBarExtra`. The menu bar label shows a compact live summary, while the popover-style dashboard exposes detailed system metrics, developer tool usage, local folder size signals, and local AI recommendations.

## Technology Choice

- Language: Swift 6 compatible source.
- UI: SwiftUI with `MenuBarExtra` for a native menu bar experience.
- Minimum OS: macOS 14.
- Package format: Swift Package Manager, so the project can be opened directly in Xcode or built with `swift build`.
- Dependencies: none for the MVP. Third-party libraries are avoided unless a later feature has a clear, documented reason.

## Module Boundaries

- `App/`: application entry point and shared app state.
- `Models/`: value types for metrics, settings, developer tools, folder usage, and recommendations.
- `Monitors/`: system and developer resource collectors. Monitors read local OS state only and do not upload data.
- `AIAnalyzer/`: local rule engine that converts metrics into recommendations with severity and actions.
- `Views/`: SwiftUI dashboard, settings, developer resources, history, and recommendation cards.
- `Utilities/`: formatting helpers, persistence wrappers, and safe shell/process utilities.
- `docs/`: architecture, privacy, roadmap, screenshots, and release notes.
- `scripts/`: repeatable build, test, and release checks.

## Data Flow

`MonitoringStore` owns refresh timing and calls monitor services on a timer. Each monitor returns a lightweight model. The store publishes a `SystemSnapshot` to SwiftUI views and passes the latest snapshot into `PerformanceAnalyzer`. Settings are stored locally via app storage and user defaults.

```mermaid
flowchart LR
    Timer["Refresh Timer"] --> Store["MonitoringStore"]
    Store --> CPU["CPUMonitor"]
    Store --> Memory["MemoryMonitor"]
    Store --> Disk["DiskMonitor"]
    Store --> Network["NetworkMonitor"]
    Store --> Process["ProcessMonitor"]
    Store --> Dev["DeveloperToolMonitor"]
    Store --> Folder["FolderSizeMonitor"]
    CPU --> Snapshot["SystemSnapshot"]
    Memory --> Snapshot
    Disk --> Snapshot
    Network --> Snapshot
    Process --> Snapshot
    Dev --> Snapshot
    Folder --> Snapshot
    Snapshot --> Analyzer["Local RuleEngine"]
    Analyzer --> UI["MenuBarExtra + Dashboard"]
```

## Privacy Principles

MacMonitorX does not call cloud APIs, does not upload metrics, and does not read file contents for folder size checks. Folder monitoring uses known cache/developer paths under the current user's home directory and only computes aggregate size.

## Testing Strategy

- Unit tests cover formatting, rule engine output, folder path construction, and model logic.
- Monitor collectors are written behind small interfaces where possible, so deterministic tests can validate behavior without requiring privileged system state.
- Build scripts run `swift test` and `swift build`.

## Release Strategy

The first release is an MVP source release. Future packaging can add a signed `.app`, Homebrew cask, and notarization workflow once a stable bundle identifier and Apple Developer signing identity are available.
