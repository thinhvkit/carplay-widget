import WidgetKit
import SwiftUI

struct CountdownEntry: TimelineEntry {
    let date: Date
    let goal: Goal

    struct Goal {
        let title: String
        let emoji: String
        let targetDate: Date
        let accent: Color

        var daysRemaining: Int {
            max(0, Calendar.current.dateComponents([.day], from: .now, to: targetDate).day ?? 0)
        }

        var isComplete: Bool { daysRemaining == 0 }

        // Replace these with your real goals — or wire up to UserDefaults / App Intents
        static var active: Goal {
            Goal(
                title: "Road Trip",
                emoji: "🗺️",
                targetDate: Calendar.current.date(
                    byAdding: .day, value: 30, to: .now
                )!,
                accent: .orange
            )
        }
    }

    static var placeholder: CountdownEntry {
        CountdownEntry(date: .now, goal: .active)
    }
}
