import Darwin
import Foundation
import MacMonitorXCore

func check(_ condition: @autoclosure () -> Bool, _ message: String) {
    if !condition() {
        FileHandle.standardError.write(Data("Check failed: \(message)\n".utf8))
        exit(1)
    }
}

check(AppInfo.name == "MacMonitorX", "app name should be MacMonitorX")
check(AppInfo.minimumMacOS == "14.0", "minimum macOS should be 14.0")
check(MetricFormatters.percent(42.4) == "42%", "percent should round to nearest integer")
check(MetricFormatters.byteRate(1024).contains("/s"), "byte rate should include per-second suffix")

print("MacMonitorXChecks passed")
