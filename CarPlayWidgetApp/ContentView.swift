import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Available Widgets") {
                    WidgetPreviewRow(
                        name: "Vibe",
                        description: "Your mood and daily quote",
                        systemImage: "face.smiling"
                    )
                    WidgetPreviewRow(
                        name: "Countdown",
                        description: "Track your personal goals",
                        systemImage: "timer"
                    )
                    WidgetPreviewRow(
                        name: "Quote",
                        description: "Daily motivational quotes",
                        systemImage: "quote.bubble"
                    )
                }
                Section("Setup") {
                    Label("Long-press your iPhone Home Screen", systemImage: "1.circle")
                    Label("Tap + and search for CarPlay Widget", systemImage: "2.circle")
                    Label("Pick a widget and tap Add Widget", systemImage: "3.circle")
                    Label("It appears automatically in CarPlay", systemImage: "4.circle")
                }
            }
            .navigationTitle("CarPlay Widget")
        }
    }
}

private struct WidgetPreviewRow: View {
    let name: String
    let description: String
    let systemImage: String

    var body: some View {
        Label {
            VStack(alignment: .leading) {
                Text(name).font(.headline)
                Text(description).font(.caption).foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: systemImage)
                .foregroundStyle(.cyan)
        }
    }
}
