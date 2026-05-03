import WidgetKit
import SwiftUI

struct VibeEntry: TimelineEntry {
    let date: Date
    let mood: Mood

    struct Mood {
        let emoji: String
        let label: String
        let quote: String
        let accent: Color

        static let presets: [Mood] = [
            Mood(emoji: "😎", label: "Focused",    quote: "Deep work wins.",          accent: .cyan),
            Mood(emoji: "🔥", label: "Energized",  quote: "Keep the momentum.",       accent: .orange),
            Mood(emoji: "🧘", label: "Calm",        quote: "Breathe. One step.",       accent: .mint),
            Mood(emoji: "💡", label: "Creative",   quote: "Ideas are everywhere.",    accent: .yellow),
            Mood(emoji: "💪", label: "Determined", quote: "You've got this.",          accent: .purple),
        ]

        static var current: Mood {
            let hour = Calendar.current.component(.hour, from: .now)
            // Rotate through presets based on hour of day so it feels personalized
            return presets[hour % presets.count]
        }
    }

    static var placeholder: VibeEntry {
        VibeEntry(date: .now, mood: .presets[0])
    }
}
