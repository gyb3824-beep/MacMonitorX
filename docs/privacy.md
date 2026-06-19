# Privacy

MacMonitorX is designed as a local-first system monitor.

## What MacMonitorX Collects Locally

- CPU usage percentage.
- Memory usage.
- Disk capacity and free space.
- Network byte counters used to compute upload and download speed.
- Process name, process ID, CPU percentage, and resident memory from local process listing.
- Aggregate folder sizes for known developer cache and model directories.

## What MacMonitorX Does Not Do

- It does not upload system metrics.
- It does not call cloud AI APIs.
- It does not collect shell command-line arguments.
- It does not read file contents for folder size checks.
- It does not delete files, caches, Docker data, models, or build artifacts.
- It does not submit telemetry.

## Local AI Insights

The AI insights in the MVP are local rule-based recommendations. They run against the current in-memory `SystemSnapshot` and produce plain-language suggestions with severity.

## Folder Monitoring

Folder monitoring uses paths derived from `FileManager.default.homeDirectoryForCurrentUser`. It checks common locations such as Downloads, Desktop, Xcode DerivedData, npm cache, conda cache, Docker containers, and Ollama models. It only computes aggregate sizes.

## Future Changes

Any future feature that changes data collection, networking, or cleanup behavior should update this document and require explicit user-facing controls.
