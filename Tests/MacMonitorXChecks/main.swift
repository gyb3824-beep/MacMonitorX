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
check(RefreshIntervalOption.allCases.map(\.rawValue) == [1, 2, 5], "settings should support 1s, 2s, and 5s refresh intervals")
check(AppSettingsDefaults.enableAIAnalysis, "AI analysis should default to enabled")
check(MetricFormatters.percent(42.4) == "42%", "percent should round to nearest integer")
check(MetricFormatters.byteRate(1024).contains("/s"), "byte rate should include per-second suffix")

let cpuMonitor = CPUMonitor()
_ = cpuMonitor.sample()
usleep(100_000)
let cpu = cpuMonitor.sample()
check((0...100).contains(cpu.usagePercent), "CPU usage should stay within 0...100")

let memory = MemoryMonitor().sample()
check(memory.totalBytes > 0, "memory total should be greater than zero")
check(memory.usedBytes <= memory.totalBytes, "memory used should not exceed total")

let disk = DiskMonitor().sample()
check(disk.totalBytes > 0, "disk total should be greater than zero")
check(disk.usedBytes <= disk.totalBytes, "disk used should not exceed total")
check(disk.freeBytes <= disk.totalBytes, "disk free should not exceed total")

let networkMonitor = NetworkMonitor()
_ = networkMonitor.sample()
usleep(100_000)
let network = networkMonitor.sample()
check(network.downloadBytesPerSecond >= 0, "download rate should not be negative")
check(network.uploadBytesPerSecond >= 0, "upload rate should not be negative")

let processes = ProcessMonitor().topProcesses(limit: 5)
check(processes.count <= 5, "process monitor should respect limit")
check(processes.allSatisfy { $0.cpuPercent >= 0 }, "process CPU should not be negative")
check(processes.allSatisfy { $0.memoryBytes > 0 }, "process memory should be positive")

let serviceSnapshot = SystemMonitorService().snapshot(processLimit: 5)
check(serviceSnapshot.topProcesses.count <= 5, "service snapshot should respect process limit")
check(serviceSnapshot.developerTools.count == DeveloperToolKind.allCases.count, "developer tool monitor should report every known tool")
check(serviceSnapshot.folderUsages.contains { $0.name == "Downloads" }, "folder monitor should include Downloads")

let monitoredFolders = FolderSizeMonitor().monitoredFolders()
check(monitoredFolders.allSatisfy { $0.url.path.hasPrefix(FileManager.default.homeDirectoryForCurrentUser.path) }, "folder monitor should only build paths under the current home directory")

let syntheticSnapshot = SystemSnapshot(
    cpu: CPUMetrics(usagePercent: 91),
    memory: MemoryMetrics(usedBytes: 9_200_000_000, totalBytes: 10_000_000_000),
    disk: DiskMetrics(usedBytes: 920_000_000_000, totalBytes: 1_000_000_000_000, freeBytes: 80_000_000_000),
    network: NetworkMetrics(downloadBytesPerSecond: 0, uploadBytesPerSecond: 0),
    topProcesses: [
        ProcessSample(pid: 10, name: "Google Chrome", cpuPercent: 2, memoryBytes: 3_000_000_000)
    ],
    developerTools: [
        DeveloperToolUsage(kind: .python, processCount: 1, cpuPercent: 44, memoryBytes: 2_500_000_000),
        DeveloperToolUsage(kind: .docker, processCount: 1, cpuPercent: 12, memoryBytes: 500_000_000)
    ],
    folderUsages: [
        FolderUsage(name: "Xcode DerivedData", path: "/tmp/DerivedData", bytes: 9_000_000_000, isAccessible: true)
    ],
    capturedAt: Date()
)
let recommendations = PerformanceAnalyzer().recommendations(for: syntheticSnapshot)
check(recommendations.contains { $0.id == "high-cpu" }, "analyzer should flag high CPU")
check(recommendations.contains { $0.id == "memory-pressure" }, "analyzer should flag memory pressure")
check(recommendations.contains { $0.id == "low-disk" }, "analyzer should flag low disk")
check(recommendations.contains { $0.id == "python-heavy" }, "analyzer should flag heavy Python workloads")
check(recommendations.allSatisfy { !$0.titleZH.isEmpty && !$0.actionEN.isEmpty }, "recommendations should include bilingual actionable text")

print("MacMonitorXChecks passed")
