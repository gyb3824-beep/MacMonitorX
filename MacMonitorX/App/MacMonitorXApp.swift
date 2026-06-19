import SwiftUI

@main
struct MacMonitorXApp: App {
    var body: some Scene {
        MenuBarExtra("MacMonitorX", systemImage: "waveform.path.ecg") {
            Text("MacMonitorX project scaffold")
                .padding()
        }
        .menuBarExtraStyle(.window)
    }
}
