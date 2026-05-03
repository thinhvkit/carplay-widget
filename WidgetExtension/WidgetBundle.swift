import WidgetKit
import SwiftUI

@main
struct CarPlayWidgetBundle: WidgetBundle {
    var body: some Widget {
        VibeWidget()
        QuoteWidget()
        CountdownWidget()
    }
}
