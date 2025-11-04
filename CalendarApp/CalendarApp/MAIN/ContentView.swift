//
//  ContentView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            TabView {
                HomeView()
                    .tabItem {
                        Image(systemName: "circle")
                    }
                
                CalendarView()
                    .tabItem {
                        Image(systemName: "calendar")
                    }
                
                ToDoView()
                    .tabItem {
                        Image(systemName: "checklist")
                    }
                
                SettingsView()
                    .tabItem {
                        Image(systemName: "gearshape")
                    }
            }
        }
    }
}

#Preview {
    ContentView()
}
