# CarPlay Widget

Three personality-themed WidgetKit widgets that appear automatically in CarPlay (iOS 26+).

## Widgets

| Widget | Description | Refresh |
|--------|-------------|---------|
| **Vibe Check** | Mood emoji + matching quote, rotates through 5 presets | Hourly |
| **Daily Quote** | Curated motivational quote | At midnight |
| **Goal Countdown** | Days remaining to your personal goal | At midnight |

## Project Structure

```
CarPlayWidgetApp/          ← Required host app (simple list UI)
WidgetExtension/
  Models/                  ← TimelineEntry types
  Providers/               ← TimelineProvider types
  Views/                   ← SwiftUI widget views
  Widgets/                 ← Widget configuration structs
  WidgetBundle.swift       ← @main bundle registering all three widgets
```

## Xcode Setup

1. **Create a new iOS App project** in Xcode (iOS 26 deployment target).
2. Replace the generated app files with `CarPlayWidgetApp/`.
3. **Add a Widget Extension target**: File → New → Target → Widget Extension.
   - Uncheck "Include Live Activity" and "Include Configuration App Intent".
   - Set bundle ID to `<your-app-bundle-id>.WidgetExtension`.
4. Replace the generated extension files with everything in `WidgetExtension/`.
5. Make sure the extension target's **Embed** setting includes it in the app.

## Personalization

### Change your goal (CountdownWidget)
Edit `WidgetExtension/Models/CountdownEntry.swift` → `Goal.active`:

```swift
static var active: Goal {
    Goal(
        title: "Vacation",
        emoji: "✈️",
        targetDate: /* your date */,
        accent: .blue
    )
}
```

### Add your own moods (VibeWidget)
Edit `VibeEntry.Mood.presets` in `WidgetExtension/Models/VibeEntry.swift`.

### Add your own quotes (QuoteWidget)
Edit the `Quote.all` array in `WidgetExtension/Models/QuoteEntry.swift`,
or replace `todaysQuote` with a network fetch using `getTimeline`'s async variant.

## CarPlay Design Rules

- `systemSmall` family only — CarPlay ignores other sizes.
- Use `.containerBackground(for: .widget) { Color.clear }` — CarPlay strips the background.
- Keep content readable in **under 2 seconds**: large text, high contrast, minimal elements.
- No interactive elements; widgets are display-only in CarPlay.

## Requirements

- iOS 26+ / Xcode 26+
- No special entitlement needed for widget-only CarPlay support.
