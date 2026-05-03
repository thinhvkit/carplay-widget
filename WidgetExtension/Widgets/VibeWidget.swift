import WidgetKit
import SwiftUI

struct VibeWidget: Widget {
    let kind = "VibeWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: VibeProvider()) { entry in
            VibeWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    Color.clear
                }
        }
        .configurationDisplayName("Vibe Check")
        .description("Your current mood and a matching quote, updated hourly.")
        .supportedFamilies([.systemSmall])
    }
}
