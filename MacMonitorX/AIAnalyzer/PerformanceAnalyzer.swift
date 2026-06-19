import Foundation

public struct PerformanceAnalyzer: Sendable {
    private let ruleEngine: RuleEngine

    public init(ruleEngine: RuleEngine = RuleEngine()) {
        self.ruleEngine = ruleEngine
    }

    public func recommendations(for snapshot: SystemSnapshot) -> [Recommendation] {
        ruleEngine.evaluate(snapshot).sorted { lhs, rhs in
            severityRank(lhs.severity) > severityRank(rhs.severity)
        }
    }

    private func severityRank(_ severity: RecommendationSeverity) -> Int {
        switch severity {
        case .low:
            return 1
        case .medium:
            return 2
        case .high:
            return 3
        }
    }
}
