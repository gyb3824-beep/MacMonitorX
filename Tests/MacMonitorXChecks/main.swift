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

print("MacMonitorXChecks passed")
