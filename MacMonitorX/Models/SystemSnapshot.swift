import Foundation

public struct CPUMetrics: Equatable, Sendable {
    public var usagePercent: Double

    public init(usagePercent: Double) {
        self.usagePercent = usagePercent
    }
}

public struct MemoryMetrics: Equatable, Sendable {
    public var usedBytes: UInt64
    public var totalBytes: UInt64

    public var usagePercent: Double {
        guard totalBytes > 0 else { return 0 }
        return Double(usedBytes) / Double(totalBytes) * 100
    }

    public init(usedBytes: UInt64, totalBytes: UInt64) {
        self.usedBytes = usedBytes
        self.totalBytes = totalBytes
    }
}

public struct DiskMetrics: Equatable, Sendable {
    public var usedBytes: UInt64
    public var totalBytes: UInt64
    public var freeBytes: UInt64

    public var usagePercent: Double {
        guard totalBytes > 0 else { return 0 }
        return Double(usedBytes) / Double(totalBytes) * 100
    }

    public init(usedBytes: UInt64, totalBytes: UInt64, freeBytes: UInt64) {
        self.usedBytes = usedBytes
        self.totalBytes = totalBytes
        self.freeBytes = freeBytes
    }
}

public struct NetworkMetrics: Equatable, Sendable {
    public var downloadBytesPerSecond: Double
    public var uploadBytesPerSecond: Double

    public init(downloadBytesPerSecond: Double, uploadBytesPerSecond: Double) {
        self.downloadBytesPerSecond = downloadBytesPerSecond
        self.uploadBytesPerSecond = uploadBytesPerSecond
    }
}

public struct ProcessSample: Identifiable, Equatable, Sendable {
    public var id: Int32 { pid }
    public var pid: Int32
    public var name: String
    public var cpuPercent: Double
    public var memoryBytes: UInt64

    public init(pid: Int32, name: String, cpuPercent: Double, memoryBytes: UInt64) {
        self.pid = pid
        self.name = name
        self.cpuPercent = cpuPercent
        self.memoryBytes = memoryBytes
    }
}

public struct SystemSnapshot: Equatable, Sendable {
    public var cpu: CPUMetrics
    public var memory: MemoryMetrics
    public var disk: DiskMetrics
    public var network: NetworkMetrics
    public var topProcesses: [ProcessSample]
    public var developerTools: [DeveloperToolUsage]
    public var folderUsages: [FolderUsage]
    public var capturedAt: Date

    public init(
        cpu: CPUMetrics,
        memory: MemoryMetrics,
        disk: DiskMetrics,
        network: NetworkMetrics,
        topProcesses: [ProcessSample],
        developerTools: [DeveloperToolUsage] = [],
        folderUsages: [FolderUsage] = [],
        capturedAt: Date
    ) {
        self.cpu = cpu
        self.memory = memory
        self.disk = disk
        self.network = network
        self.topProcesses = topProcesses
        self.developerTools = developerTools
        self.folderUsages = folderUsages
        self.capturedAt = capturedAt
    }

    public static let empty = SystemSnapshot(
        cpu: CPUMetrics(usagePercent: 0),
        memory: MemoryMetrics(usedBytes: 0, totalBytes: 0),
        disk: DiskMetrics(usedBytes: 0, totalBytes: 0, freeBytes: 0),
        network: NetworkMetrics(downloadBytesPerSecond: 0, uploadBytesPerSecond: 0),
        topProcesses: [],
        developerTools: [],
        folderUsages: [],
        capturedAt: Date()
    )
}
