#!/usr/bin/env bash
set -euo pipefail

swift run MacMonitorXChecks
swift build -c release
./scripts/package_app.sh release
if git grep -nE '(AKIA|AIza|sk-[A-Za-z0-9]|BEGIN (RSA|OPENSSH|PRIVATE) KEY|password=|token=|secret=)' -- . ':!Package.resolved' ':!scripts/release_check.sh'; then
  echo "Potential secret patterns found. Review before release." >&2
  exit 1
fi
