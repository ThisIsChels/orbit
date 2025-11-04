//
//  CalendarApp.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

@main
struct CalendarApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(ColorScheme.dark)
                .tint(.appText)
                .environment(\.colorScheme, .dark)
                .background(Color.appBackground)
        }
    }
}
