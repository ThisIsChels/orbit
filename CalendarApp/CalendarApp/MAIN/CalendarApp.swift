//
//  CalendarApp.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//


import SwiftUI
import SwiftData

@main
struct CalendarAppApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            CalendarEventData.self,
            ReminderData.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .applyAppTheme()
                .appBackgroundToEdges()
                .preferredColorScheme(.dark)
        }
        .modelContainer(sharedModelContainer)
    }
}
