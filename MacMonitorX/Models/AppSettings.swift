import Foundation

public enum RefreshIntervalOption: Double, CaseIterable, Identifiable, Sendable {
    case oneSecond = 1
    case twoSeconds = 2
    case fiveSeconds = 5

    public var id: Double { rawValue }

    public var label: String {
        switch self {
        case .oneSecond:
            return "1s"
        case .twoSeconds:
            return "2s"
        case .fiveSeconds:
            return "5s"
        }
    }
}

public enum AppSettingsDefaults {
    public static let refreshInterval = RefreshIntervalOption.twoSeconds
    public static let showCPU = true
    public static let showMemory = true
    public static let showDisk = false
    public static let showNetwork = true
    public static let showDetailedValues = true
    public static let enableAIAnalysis = true
    public static let launchAtLogin = false
}
