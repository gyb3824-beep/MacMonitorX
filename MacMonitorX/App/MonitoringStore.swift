import Foundation
import MacMonitorXCore

@MainActor
final class MonitoringStore: ObservableObject {
    @Published private(set) var snapshot: SystemSnapshot = .empty
    @Published private(set) var recommendations: [Recommendation] = []

    private let monitorService = SystemMonitorService()
    private let analyzer = PerformanceAnalyzer()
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
        let newSnapshot = monitorService.snapshot(processLimit: 5)
        snapshot = newSnapshot
        recommendations = analyzer.recommendations(for: newSnapshot)
    }
}
