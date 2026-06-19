import MacMonitorXCore
import SwiftUI

struct RecommendationsView: View {
    let recommendations: [Recommendation]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Local AI Insights")
                .font(.headline)

            if recommendations.isEmpty {
                Text("No issues detected by local rules.")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(recommendations.prefix(4)) { recommendation in
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text(recommendation.severity.rawValue)
                                .font(.caption.weight(.bold))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(severityColor(recommendation.severity).opacity(0.16), in: Capsule())
                                .foregroundStyle(severityColor(recommendation.severity))
                            Text(recommendation.titleEN)
                                .font(.callout.weight(.semibold))
                            Spacer()
                        }
                        Text(recommendation.detailEN)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(recommendation.titleZH)
                            .font(.caption.weight(.semibold))
                        Text(recommendation.actionZH)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(10)
                    .background(.quaternary, in: RoundedRectangle(cornerRadius: 8))
                }
            }
        }
    }

    private func severityColor(_ severity: RecommendationSeverity) -> Color {
        switch severity {
        case .low:
            return .blue
        case .medium:
            return .orange
        case .high:
            return .red
        }
    }
}
