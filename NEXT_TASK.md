# Next Task

## Resume Point

Start Phase 4 by adding the local AI performance analyzer, modular rules, severity, bilingual recommendation text, and recommendation cards.

## Files To Check

- `Package.swift`
- `MacMonitorX/AIAnalyzer/Recommendation.swift`
- `MacMonitorX/AIAnalyzer/RuleEngine.swift`
- `MacMonitorX/AIAnalyzer/PerformanceAnalyzer.swift`
- `MacMonitorX/Views/RecommendationsView.swift`
- `MacMonitorX/Models/SystemSnapshot.swift`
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

- Generate local English and Chinese recommendations from current metrics.
- Add severity: low, medium, high.
- Add Dashboard recommendation cards.

## Recovery Prompt

请读取 `NEXT_TASK.md` 和 `PROJECT_PROGRESS.md`，从上次中断处继续完成 MacMonitorX。
