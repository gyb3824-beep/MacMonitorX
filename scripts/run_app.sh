#!/usr/bin/env bash
set -euo pipefail

"$(dirname "$0")/package_app.sh" debug
open .build/MacMonitorX.app
