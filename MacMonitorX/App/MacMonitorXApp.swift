import SwiftUI

@main
struct MacMonitorXApp: App {
    @StateObject private var store = MonitoringStore()

    var body: some Scene {
        MenuBarExtra {
            DashboardView()
                .environmentObject(store)
        } label: {
            MenuBarLabelView(snapshot: store.snapshot)
        }
        .menuBarExtraStyle(.window)
    }
}
