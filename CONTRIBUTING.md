# Contributing To MacMonitorX

Thanks for helping improve MacMonitorX.

## Development Setup

```bash
swift build
swift run MacMonitorXChecks
```

Open the package in Xcode on macOS 14 or newer for the best app debugging experience.

## Privacy Rules

- Do not add telemetry or cloud upload of system metrics.
- Do not log secrets, tokens, command-line arguments, or file contents.
- Do not add automatic deletion or cleanup behavior without a separate design discussion.
- Folder monitors should compute aggregate sizes only.

## Pull Request Checklist

- Explain the user-facing change.
- Add or update `MacMonitorXChecks` coverage for deterministic logic.
- Run `./scripts/release_check.sh`.
- Update docs when behavior or privacy posture changes.

## Code Style

- Prefer Apple platform APIs.
- Keep monitors small and focused.
- Keep UI quiet, scannable, and useful for repeated daily use.
- Avoid third-party dependencies unless the benefit and license are clear.
