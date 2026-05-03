import WidgetKit
import SwiftUI

struct QuoteEntry: TimelineEntry {
    let date: Date
    let quote: Quote

    struct Quote {
        let text: String
        let author: String

        // Curated daily driver quotes — swap with your own or fetch from an API
        static let all: [Quote] = [
            Quote(text: "The journey of a thousand miles begins with one step.", author: "Lao Tzu"),
            Quote(text: "Do what you can, with what you have, where you are.", author: "Roosevelt"),
            Quote(text: "It always seems impossible until it's done.", author: "Mandela"),
            Quote(text: "Focus on the journey, not the destination.", author: "Holmes"),
            Quote(text: "Energy and persistence conquer all things.", author: "Franklin"),
            Quote(text: "Act as if what you do makes a difference. It does.", author: "James"),
            Quote(text: "You are never too old to set another goal.", author: "Lewis"),
        ]

        static var todaysQuote: Quote {
            let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: .now) ?? 1
            return all[dayOfYear % all.count]
        }
    }

    static var placeholder: QuoteEntry {
        QuoteEntry(date: .now, quote: .all[0])
    }
}
