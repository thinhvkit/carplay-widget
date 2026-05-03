import WidgetKit

struct VibeProvider: TimelineProvider {
    func placeholder(in context: Context) -> VibeEntry {
        .placeholder
    }

    func getSnapshot(in context: Context, completion: @escaping (VibeEntry) -> Void) {
        completion(.placeholder)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<VibeEntry>) -> Void) {
        let entry = VibeEntry(date: .now, mood: .current)
        // Refresh every hour so the mood rotates naturally through the day
        let next = Calendar.current.date(byAdding: .hour, value: 1, to: .now)!
        completion(Timeline(entries: [entry], policy: .after(next)))
    }
}
