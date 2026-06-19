import MacMonitorXCore
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var settings: SettingsStore

    var body: some View {
        Form {
            Section("Refresh") {
                Picker("Interval", selection: $settings.refreshInterval) {
                    ForEach(RefreshIntervalOption.allCases) { option in
                        Text(option.label).tag(option)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("Menu Bar") {
                Toggle("CPU", isOn: $settings.showCPU)
                Toggle("Memory", isOn: $settings.showMemory)
                Toggle("Disk", isOn: $settings.showDisk)
                Toggle("Network", isOn: $settings.showNetwork)
                Toggle("Show detailed values", isOn: $settings.showDetailedValues)
            }

            Section("Insights") {
                Toggle("Enable local AI analysis", isOn: $settings.enableAIAnalysis)
                Text("Rules run locally on current metrics. No cloud upload.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Section("Startup") {
                Toggle("Open at login", isOn: $settings.launchAtLogin)
                Text("Saved for the app UI. Real login item registration will be enabled when distributed as a signed app bundle.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
    }
}
