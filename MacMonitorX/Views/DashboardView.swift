import MacMonitorXCore
import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var store: MonitoringStore
    @EnvironmentObject private var settings: SettingsStore

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header
            TabView {
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        metricGrid
                        processSection
                        DeveloperToolsView(tools: store.snapshot.developerTools, folders: store.snapshot.folderUsages)
                        if settings.enableAIAnalysis {
                            RecommendationsView(recommendations: store.recommendations)
                        }
                    }
                    .padding(.trailing, 4)
                }
                .tabItem {
                    Label("Monitor", systemImage: "gauge.with.dots.needle.bottom.50percent")
                }

                SettingsView()
                    .environmentObject(settings)
                    .tabItem {
                        Label("Settings", systemImage: "gearshape")
                    }
            }
            .frame(height: 580)
            footer
        }
        .frame(width: 500)
        .padding(18)
    }

    private var header: some View {
        HStack {
            Label("MacMonitorX", systemImage: "waveform.path.ecg")
                .font(.title3.weight(.semibold))
            Spacer()
            Button {
                store.refresh()
            } label: {
                Image(systemName: "arrow.clockwise")
            }
            .buttonStyle(.borderless)
            .help("Refresh")
        }
    }

    private var metricGrid: some View {
        Grid(alignment: .leading, horizontalSpacing: 14, verticalSpacing: 10) {
            GridRow {
                MetricTile(title: "CPU", value: MetricFormatters.percent(store.snapshot.cpu.usagePercent), systemImage: "cpu")
                MetricTile(
                    title: "Memory",
                    value: "\(MetricFormatters.bytes(store.snapshot.memory.usedBytes)) / \(MetricFormatters.bytes(store.snapshot.memory.totalBytes))",
                    systemImage: "memorychip"
                )
            }
            GridRow {
                MetricTile(
                    title: "Disk",
                    value: "\(MetricFormatters.bytes(store.snapshot.disk.usedBytes)) / \(MetricFormatters.bytes(store.snapshot.disk.totalBytes))",
                    systemImage: "internaldrive"
                )
                MetricTile(
                    title: "Network",
                    value: "↓ \(MetricFormatters.byteRate(store.snapshot.network.downloadBytesPerSecond))  ↑ \(MetricFormatters.byteRate(store.snapshot.network.uploadBytesPerSecond))",
                    systemImage: "network"
                )
            }
        }
    }

    private var processSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Top Processes")
                .font(.headline)

            if store.snapshot.topProcesses.isEmpty {
                Text("No process samples available.")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(store.snapshot.topProcesses) { process in
                    HStack(spacing: 10) {
                        Text(process.name)
                            .lineLimit(1)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text("CPU \(MetricFormatters.percent(process.cpuPercent))")
                            .monospacedDigit()
                        Text(MetricFormatters.bytes(process.memoryBytes))
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    .font(.callout)
                }
            }
        }
    }

    private var footer: some View {
        HStack {
            Text("Last refresh: \(MetricFormatters.shortTime(store.snapshot.capturedAt))")
                .foregroundStyle(.secondary)
            Spacer()
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
        }
        .font(.footnote)
    }
}

private struct MetricTile: View {
    let title: String
    let value: String
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: systemImage)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            Text(value)
                .font(.system(.body, design: .rounded).weight(.semibold))
                .lineLimit(2)
                .minimumScaleFactor(0.8)
        }
        .frame(width: 206, height: 74, alignment: .leading)
        .padding(10)
        .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))
    }
}
