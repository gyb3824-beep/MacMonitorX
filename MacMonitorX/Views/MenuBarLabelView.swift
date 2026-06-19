import MacMonitorXCore
import SwiftUI

struct MenuBarLabelView: View {
    let snapshot: SystemSnapshot

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "cpu")
            Text("CPU \(MetricFormatters.percent(snapshot.cpu.usagePercent))")
            Text("MEM \(MetricFormatters.percent(snapshot.memory.usagePercent))")
            Text("↓ \(MetricFormatters.byteRate(snapshot.network.downloadBytesPerSecond))")
        }
        .monospacedDigit()
    }
}
