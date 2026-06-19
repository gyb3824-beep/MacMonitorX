import Foundation

public final class SystemMonitorService {
    private let cpuMonitor: CPUMonitor
    private let memoryMonitor: MemoryMonitor
    private let diskMonitor: DiskMonitor
    private let networkMonitor: NetworkMonitor
    private let processMonitor: ProcessMonitor
    private let developerToolMonitor: DeveloperToolMonitor
    private let folderSizeMonitor: FolderSizeMonitor

    public init(
        cpuMonitor: CPUMonitor = CPUMonitor(),
        memoryMonitor: MemoryMonitor = MemoryMonitor(),
        diskMonitor: DiskMonitor = DiskMonitor(),
        networkMonitor: NetworkMonitor = NetworkMonitor(),
        processMonitor: ProcessMonitor = ProcessMonitor(),
        developerToolMonitor: DeveloperToolMonitor = DeveloperToolMonitor(),
        folderSizeMonitor: FolderSizeMonitor = FolderSizeMonitor()
    ) {
        self.cpuMonitor = cpuMonitor
        self.memoryMonitor = memoryMonitor
        self.diskMonitor = diskMonitor
        self.networkMonitor = networkMonitor
        self.processMonitor = processMonitor
        self.developerToolMonitor = developerToolMonitor
        self.folderSizeMonitor = folderSizeMonitor
    }

    public func snapshot(processLimit: Int = 5) -> SystemSnapshot {
        SystemSnapshot(
            cpu: cpuMonitor.sample(),
            memory: memoryMonitor.sample(),
            disk: diskMonitor.sample(),
            network: networkMonitor.sample(),
            topProcesses: processMonitor.topProcesses(limit: processLimit),
            developerTools: developerToolMonitor.sample(),
            folderUsages: folderSizeMonitor.sample(),
            capturedAt: Date()
        )
    }
}
