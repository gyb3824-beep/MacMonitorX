import Foundation
import MacMonitorXCore

@MainActor
final class MonitoringStore: ObservableObject {
    @Published private(set) var snapshot: SystemSnapshot = .empty

    private let monitorService = SystemMonitorService()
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
        snapshot = monitorService.snapshot(processLimit: 5)
    }
}
