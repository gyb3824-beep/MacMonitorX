import Foundation
import MacMonitorXCore

@MainActor
final class SettingsStore: ObservableObject {
    @Published var refreshInterval: RefreshIntervalOption {
        didSet { defaults.set(refreshInterval.rawValue, forKey: Keys.refreshInterval) }
    }
    @Published var showCPU: Bool {
        didSet { defaults.set(showCPU, forKey: Keys.showCPU) }
    }
    @Published var showMemory: Bool {
        didSet { defaults.set(showMemory, forKey: Keys.showMemory) }
    }
    @Published var showDisk: Bool {
        didSet { defaults.set(showDisk, forKey: Keys.showDisk) }
    }
    @Published var showNetwork: Bool {
        didSet { defaults.set(showNetwork, forKey: Keys.showNetwork) }
    }
    @Published var showDetailedValues: Bool {
        didSet { defaults.set(showDetailedValues, forKey: Keys.showDetailedValues) }
    }
    @Published var enableAIAnalysis: Bool {
        didSet { defaults.set(enableAIAnalysis, forKey: Keys.enableAIAnalysis) }
    }
    @Published var launchAtLogin: Bool {
        didSet { defaults.set(launchAtLogin, forKey: Keys.launchAtLogin) }
    }

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let intervalValue = defaults.object(forKey: Keys.refreshInterval) as? Double
        self.refreshInterval = intervalValue.flatMap(RefreshIntervalOption.init(rawValue:)) ?? AppSettingsDefaults.refreshInterval
        self.showCPU = defaults.object(forKey: Keys.showCPU) as? Bool ?? AppSettingsDefaults.showCPU
        self.showMemory = defaults.object(forKey: Keys.showMemory) as? Bool ?? AppSettingsDefaults.showMemory
        self.showDisk = defaults.object(forKey: Keys.showDisk) as? Bool ?? AppSettingsDefaults.showDisk
        self.showNetwork = defaults.object(forKey: Keys.showNetwork) as? Bool ?? AppSettingsDefaults.showNetwork
        self.showDetailedValues = defaults.object(forKey: Keys.showDetailedValues) as? Bool ?? AppSettingsDefaults.showDetailedValues
        self.enableAIAnalysis = defaults.object(forKey: Keys.enableAIAnalysis) as? Bool ?? AppSettingsDefaults.enableAIAnalysis
        self.launchAtLogin = defaults.object(forKey: Keys.launchAtLogin) as? Bool ?? AppSettingsDefaults.launchAtLogin
    }
}

private enum Keys {
    static let refreshInterval = "refreshInterval"
    static let showCPU = "showCPU"
    static let showMemory = "showMemory"
    static let showDisk = "showDisk"
    static let showNetwork = "showNetwork"
    static let showDetailedValues = "showDetailedValues"
    static let enableAIAnalysis = "enableAIAnalysis"
    static let launchAtLogin = "launchAtLogin"
}
