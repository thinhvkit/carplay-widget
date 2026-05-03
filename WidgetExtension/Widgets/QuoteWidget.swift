import WidgetKit
import SwiftUI

struct QuoteWidget: Widget {
    let kind = "QuoteWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QuoteProvider()) { entry in
            QuoteWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    Color.clear
                }
        }
        .configurationDisplayName("Daily Quote")
        .description("A fresh motivational quote every morning.")
        .supportedFamilies([.systemSmall])
    }
}
