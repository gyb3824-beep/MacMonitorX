import Foundation

public enum RecommendationSeverity: String, CaseIterable, Sendable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"
}

public struct Recommendation: Identifiable, Equatable, Sendable {
    public var id: String
    public var severity: RecommendationSeverity
    public var titleEN: String
    public var titleZH: String
    public var detailEN: String
    public var detailZH: String
    public var actionEN: String
    public var actionZH: String

    public init(
        id: String,
        severity: RecommendationSeverity,
        titleEN: String,
        titleZH: String,
        detailEN: String,
        detailZH: String,
        actionEN: String,
        actionZH: String
    ) {
        self.id = id
        self.severity = severity
        self.titleEN = titleEN
        self.titleZH = titleZH
        self.detailEN = detailEN
        self.detailZH = detailZH
        self.actionEN = actionEN
        self.actionZH = actionZH
    }
}
