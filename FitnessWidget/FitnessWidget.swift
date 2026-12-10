//
//  FitnessWidget.swift
//  FitnessWidget
//
//  Created by Nathaniel Abraha on 2026-12-09.
//
/*
 What this code does
- Reads calories from shared storage.
- Reads protein from shared storage.
- Places both values into SimpleEntry.
- Sends the information to your widget.
 */

import WidgetKit
import SwiftUI

struct Provider: AppIntentTimelineProvider {


    // Reads nutrition data from shared storage (App Groups)
    func makeEntry(date: Date, configuration: ConfigurationAppIntent) -> SimpleEntry {

        // Access shared data saved by the main FitLife app
        let sharedDefaults = UserDefaults(suiteName: "group.FitLife")

        // Retrieve calories and protein totals
        let calories = sharedDefaults?.double(forKey: "calories") ?? 0
        let protein = sharedDefaults?.double(forKey: "protein") ?? 0

        // Pass the nutrition data into the widget entry
        return SimpleEntry(
            date: date,
            configuration: configuration,
            calories: calories,
            protein: protein
        )
    }

    // Provides sample data when the widget first loads
    func placeholder(in context: Context) -> SimpleEntry {
        makeEntry(date: Date(), configuration: ConfigurationAppIntent())
    }
    
    // Provides a preview of the widget
    func snapshot(for configuration: ConfigurationAppIntent, in context: Context) async -> SimpleEntry {
        makeEntry(date: Date(), configuration: configuration)
    }
    
    // Creates the widget timeline and loads the current nutrition data
    func timeline(for configuration: ConfigurationAppIntent, in context: Context) async -> Timeline<SimpleEntry> {
        let entry = makeEntry(date: Date(), configuration: configuration)
        
        // Waits for the app to request another refresh
        return Timeline(entries: [entry], policy: .never)
    }
}

// Stores the information that will be displayed in the widget
struct SimpleEntry: TimelineEntry {

    let date: Date
    let configuration: ConfigurationAppIntent

    // Nutrition totals received from shared storage
    let calories: Double
    let protein: Double

}

// Displays the nutrition information on the widget
struct FitnessWidgetEntryView: View {

    var entry: Provider.Entry

    var body: some View {

        VStack(alignment: .leading, spacing: 10) {

            // Widget title
            Text("FitLife")
                .font(.headline)
                .foregroundColor(.white)

            Divider()

            // Displays calories and protein horizontally
            HStack(alignment: .center, spacing: 20) {

                // Calories
                VStack(alignment: .leading, spacing: 5) {
                    Text("Calories")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))

                    Text("\(String(format: "%.1f", entry.calories))")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                }

                // Protein
                VStack(alignment: .leading, spacing: 5) {
                    Text("Protein")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))

                    Text("\(String(format: "%.1f", entry.protein)) g")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                }
            }

            Spacer()
        }
        .padding()
    }
}


// Configures the fitness widget
struct FitnessWidget: Widget {
    let kind: String = "FitnessWidget"

    var body: some WidgetConfiguration {
        
        // Connects the widget to its data provider
        AppIntentConfiguration(kind: kind, intent: ConfigurationAppIntent.self, provider: Provider()) { entry in
            FitnessWidgetEntryView(entry: entry)
            // Changes the backgroud colour
                .containerBackground(Color.purple, for: .widget)
        }
    }
}

// Creates sample configurations for widget previews
extension ConfigurationAppIntent {
    fileprivate static var smiley: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "😀"
        return intent
    }
    
    fileprivate static var starEyes: ConfigurationAppIntent {
        let intent = ConfigurationAppIntent()
        intent.favoriteEmoji = "🤩"
        return intent
    }
}

#Preview(as: .systemSmall) {
    FitnessWidget()
} timeline: {
    // Preview with the smiley configuration
    SimpleEntry(date: .now, configuration: .smiley, calories: 0, protein: 0)
    // Preview with the star eyes configuration
    SimpleEntry(date: .now, configuration: .starEyes, calories: 0, protein: 0)
}
