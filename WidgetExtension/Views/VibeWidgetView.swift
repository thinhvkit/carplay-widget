import SwiftUI
import WidgetKit

struct VibeWidgetView: View {
    let entry: VibeEntry
    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Subtle gradient backdrop — removed in CarPlay (widgetBackground stripped)
            ContainerRelativeShape()
                .fill(entry.mood.accent.opacity(0.15).gradient)

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.mood.emoji)
                    .font(.system(size: 36))

                Text(entry.mood.label)
                    .font(.headline)
                    .foregroundStyle(entry.mood.accent)

                Text(entry.mood.quote)
                    .font(.caption)
                    .foregroundStyle(.primary.opacity(0.8))
                    .lineLimit(2)

                Text(entry.date, style: .time)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .padding(12)
        }
    }
}

#Preview(as: .systemSmall) {
    VibeWidget()
} timeline: {
    VibeEntry.placeholder
}
