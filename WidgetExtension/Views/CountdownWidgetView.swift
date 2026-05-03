import SwiftUI
import WidgetKit

struct CountdownWidgetView: View {
    let entry: CountdownEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(entry.goal.emoji)
                    .font(.system(size: 28))
                Spacer()
                Image(systemName: "flag.checkered")
                    .foregroundStyle(entry.goal.accent)
            }

            Spacer(minLength: 0)

            if entry.goal.isComplete {
                Text("You made it!")
                    .font(.headline)
                    .foregroundStyle(entry.goal.accent)
            } else {
                Text("\(entry.goal.daysRemaining)")
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .foregroundStyle(entry.goal.accent)
                    .minimumScaleFactor(0.5)
                    .lineLimit(1)

                Text("days to \(entry.goal.title)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

#Preview(as: .systemSmall) {
    CountdownWidget()
} timeline: {
    CountdownEntry.placeholder
}
