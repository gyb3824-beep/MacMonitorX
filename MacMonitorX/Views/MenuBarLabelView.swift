import MacMonitorXCore
import SwiftUI

struct MenuBarLabelView: View {
    let snapshot: SystemSnapshot
    @ObservedObject var settings: SettingsStore

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "cpu")
            if settings.showCPU {
                Text(settings.showDetailedValues ? "CPU \(MetricFormatters.percent(snapshot.cpu.usagePercent))" : "CPU")
            }
            if settings.showMemory {
                Text(settings.showDetailedValues ? "MEM \(MetricFormatters.percent(snapshot.memory.usagePercent))" : "MEM")
            }
            if settings.showDisk {
                Text(settings.showDetailedValues ? "DISK \(MetricFormatters.percent(snapshot.disk.usagePercent))" : "DISK")
            }
            if settings.showNetwork {
                Text(settings.showDetailedValues ? "↓ \(MetricFormatters.byteRate(snapshot.network.downloadBytesPerSecond))" : "NET")
            }
        }
        .monospacedDigit()
    }
}
