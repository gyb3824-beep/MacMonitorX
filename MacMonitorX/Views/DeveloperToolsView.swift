import MacMonitorXCore
import SwiftUI

struct DeveloperToolsView: View {
    let tools: [DeveloperToolUsage]
    let folders: [FolderUsage]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Developer Resources")
                .font(.headline)

            if activeTools.isEmpty {
                Text("No active developer tools detected.")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(activeTools) { tool in
                    HStack(spacing: 10) {
                        Text(tool.kind.rawValue)
                            .frame(width: 92, alignment: .leading)
                        Text("\(tool.processCount) proc")
                            .foregroundStyle(.secondary)
                        Text("CPU \(MetricFormatters.percent(tool.cpuPercent))")
                            .monospacedDigit()
                        Text(MetricFormatters.bytes(tool.memoryBytes))
                            .monospacedDigit()
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    .font(.callout)
                }
            }

            Divider()

            Text("Cleanup Signals")
                .font(.headline)

            ForEach(topFolders) { folder in
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(folder.name)
                        Text(folder.path.replacingOccurrences(of: FileManager.default.homeDirectoryForCurrentUser.path, with: "~"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    Spacer()
                    Text(folder.isAccessible ? MetricFormatters.bytes(folder.bytes) : "Unavailable")
                        .monospacedDigit()
                        .foregroundStyle(folder.bytes > 5_000_000_000 ? .orange : .secondary)
                }
                .font(.callout)
            }
        }
    }

    private var activeTools: [DeveloperToolUsage] {
        tools
            .filter { $0.processCount > 0 }
            .sorted { $0.memoryBytes > $1.memoryBytes }
    }

    private var topFolders: [FolderUsage] {
        folders
            .sorted { $0.bytes > $1.bytes }
            .prefix(6)
            .map { $0 }
    }
}
