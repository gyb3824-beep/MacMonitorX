# Next Task

## Resume Point

Start Phase 3 by adding developer resource monitoring for common developer and AI tools plus safe folder-size scanning for cache-heavy directories.

## Files To Check

- `Package.swift`
- `MacMonitorX/Monitors/ProcessMonitor.swift`
- `MacMonitorX/Monitors/DeveloperToolMonitor.swift`
- `MacMonitorX/Monitors/FolderSizeMonitor.swift`
- `MacMonitorX/Models/DeveloperResource.swift`
- `MacMonitorX/Views/DeveloperToolsView.swift`
- `Tests/MacMonitorXChecks/main.swift`
- `docs/architecture.md`
- `PROJECT_PROGRESS.md`
- `TODO.md`

## Commands

```bash
swift build
swift run MacMonitorXChecks
```

## Unfinished Items

- Detect VSCode, Xcode, Terminal, Docker, Python, Node, Git, and Ollama by process name.
- Scan folder sizes under the current user's home directory without reading file contents.
- Display developer resource data in the dashboard.

## Recovery Prompt

请读取 `NEXT_TASK.md` 和 `PROJECT_PROGRESS.md`，从上次中断处继续完成 MacMonitorX。
