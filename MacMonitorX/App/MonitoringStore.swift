import Foundation
import MacMonitorXCore

@MainActor
final class MonitoringStore: ObservableObject {
    @Published private(set) var snapshot: SystemSnapshot = .empty

    private let cpuMonitor = CPUMonitor()
    private let memoryMonitor = MemoryMonitor()
    private let diskMonitor = DiskMonitor()
    private let networkMonitor = NetworkMonitor()
    private let processMonitor = ProcessMonitor()
    private var timer: Timer?

    init() {
        refresh()
        start(interval: 2)
    }

    func start(interval: TimeInterval) {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.refresh()
            }
        }
    }

    func refresh() {
        snapshot = SystemSnapshot(
            cpu: cpuMonitor.sample(),
            memory: memoryMonitor.sample(),
            disk: diskMonitor.sample(),
            network: networkMonitor.sample(),
            topProcesses: processMonitor.topProcesses(limit: 5),
            capturedAt: Date()
        )
    }
}
