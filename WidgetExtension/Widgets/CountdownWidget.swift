import WidgetKit
import SwiftUI

struct CountdownWidget: Widget {
    let kind = "CountdownWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: CountdownProvider()) { entry in
            CountdownWidgetView(entry: entry)
                .containerBackground(for: .widget) {
                    Color.clear
                }
        }
        .configurationDisplayName("Goal Countdown")
        .description("Days remaining until your personal goal.")
        .supportedFamilies([.systemSmall])
    }
}
