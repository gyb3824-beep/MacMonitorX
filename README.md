# MacMonitorX

> A lightweight macOS menu bar system monitor with local AI performance insights and developer resource tracking.

![Platform](https://img.shields.io/badge/platform-macOS%2014%2B-blue)
![Swift](https://img.shields.io/badge/Swift-6-orange)
![License](https://img.shields.io/badge/license-MIT-green)
![Privacy](https://img.shields.io/badge/privacy-local--first-brightgreen)

MacMonitorX is a native SwiftUI menu bar monitor for developers, AI builders, and Mac power users. It tracks CPU, memory, disk, network speed, top processes, developer tool usage, cache-heavy folders, and local rule-based AI recommendations without uploading your system data.

## Screenshots

> Screenshots and GIF demos will be added after the first packaged app build.

| Menu Bar | Dashboard | Local AI Insights |
| --- | --- | --- |
| ![Menu bar placeholder](docs/screenshots/menu-bar-placeholder.svg) | ![Dashboard placeholder](docs/screenshots/dashboard-placeholder.svg) | ![Insights placeholder](docs/screenshots/insights-placeholder.svg) |

## Features

- Lightweight macOS menu bar monitor built with SwiftUI `MenuBarExtra`.
- CPU, memory, disk, download speed, and upload speed display.
- Detailed dashboard with top resource-consuming processes.
- Developer resource tracking for VSCode, Xcode, Terminal, Docker, Python, Node, Git, and Ollama.
- Folder size signals for Downloads, Desktop, Xcode DerivedData, npm, conda, Ollama, and Docker-related caches.
- Local AI performance insights with severity: Low, Medium, High.
- Bilingual recommendations in English and Chinese.
- Settings for refresh interval, menu bar display items, detailed values, launch-at-login preference, and local AI analysis.
- Privacy-first design: no cloud upload, no external telemetry, no automatic cleanup.

## Why MacMonitorX?

Existing macOS monitors are excellent at general system stats. MacMonitorX focuses on the developer workstation:

- It knows common developer and AI workloads, not just CPU graphs.
- It points at likely cleanup targets such as DerivedData, npm cache, Docker data, and Ollama models.
- It explains pressure in plain language so you can decide what to do next.
- It avoids cloud analysis and keeps recommendations local.

## Comparison

| Capability | MacMonitorX | Stats | iStat Menus |
| --- | --- | --- | --- |
| Menu bar system stats | Yes | Yes | Yes |
| Developer tool resource grouping | Yes | Limited | Limited |
| Local AI-style recommendations | Yes | No | No |
| Cache and model folder signals | Yes | No | Limited |
| Privacy-first no cloud upload | Yes | Yes | Product dependent |
| Open source | Yes | Yes | No |

## Installation

MacMonitorX is currently source-first.

```bash
git clone https://github.com/YOUR_ACCOUNT/MacMonitorX.git
cd MacMonitorX
./scripts/run_app.sh
```

`swift run MacMonitorX` builds and launches the raw executable, but menu bar apps are more reliable when launched as a `.app` bundle. `./scripts/run_app.sh` creates `.build/MacMonitorX.app` and opens it.

For the best development experience, open the package in Xcode on macOS 14 or newer and run the `MacMonitorX` executable target.

## Start Automatically At Login

During the source-first stage, install a user LaunchAgent:

```bash
./scripts/install_launch_agent.sh
```

This builds `.build/MacMonitorX.app`, writes `~/Library/LaunchAgents/com.gyb3824.MacMonitorX.plist`, and starts the app. After that, MacMonitorX opens automatically when you log in to macOS.

To remove auto-start:

```bash
./scripts/uninstall_launch_agent.sh
```

This local LaunchAgent approach is intended for source installs. A future signed release can use the native macOS Login Items API.

## Build From Source

Requirements:

- macOS 14 or newer
- Apple Silicon recommended
- Swift 6 compatible toolchain
- Xcode recommended for app running and packaging

Commands:

```bash
./scripts/build.sh
./scripts/test.sh
./scripts/release_check.sh
./scripts/package_app.sh release
./scripts/install_launch_agent.sh
```

This repository uses `MacMonitorXChecks`, a portable executable check target, because some Command Line Tools environments do not expose `XCTest` or Swift `Testing`.

## Privacy

MacMonitorX runs locally. It does not upload metrics, call cloud APIs, collect command-line arguments, or delete files. Folder checks compute aggregate size only. See [docs/privacy.md](docs/privacy.md).

## Roadmap

- Packaged signed `.app` release.
- Screenshot and GIF demo.
- Recent 5-minute CPU, memory, and network charts.
- Diagnostic report export.
- Homebrew cask.
- Optional signed launch-at-login integration.

See [docs/roadmap.md](docs/roadmap.md).

## Contributing

Issues and pull requests are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before sending changes.

## License

MIT License. See [LICENSE](LICENSE).
