//
//  CalendarApp.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

@main
struct CalendarAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()              // or HomeView / TabView
                .applyAppTheme()       // ← sets text/icons + background defaults
                .appBackgroundToEdges()// ← extends background under safe areas
                .preferredColorScheme(.dark) // optional if you want dark UI
        }
    }
}
