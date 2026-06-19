# Next Task

## Resume Point

Start Phase 2 by hardening monitor modules and adding deterministic checks around formatting and monitor output invariants.

## Files To Check

- `Package.swift`
- `MacMonitorX/Monitors/CPUMonitor.swift`
- `MacMonitorX/Monitors/MemoryMonitor.swift`
- `MacMonitorX/Monitors/DiskMonitor.swift`
- `MacMonitorX/Monitors/NetworkMonitor.swift`
- `MacMonitorX/Monitors/ProcessMonitor.swift`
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

- Add more check coverage for monitor output bounds.
- Consider adding debug descriptions without logging sensitive details.

## Recovery Prompt

请读取 `NEXT_TASK.md` 和 `PROJECT_PROGRESS.md`，从上次中断处继续完成 MacMonitorX。
