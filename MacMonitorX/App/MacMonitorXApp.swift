import SwiftUI

@main
struct MacMonitorXApp: App {
    @StateObject private var store = MonitoringStore()
    @StateObject private var settings = SettingsStore()

    var body: some Scene {
        MenuBarExtra {
            DashboardView()
                .environmentObject(store)
                .environmentObject(settings)
                .onChange(of: settings.refreshInterval) { _, newValue in
                    store.start(interval: newValue.rawValue)
                }
        } label: {
            MenuBarLabelView(snapshot: store.snapshot, settings: settings)
        }
        .menuBarExtraStyle(.window)
    }
}
