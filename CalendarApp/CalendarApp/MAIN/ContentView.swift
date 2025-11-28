//
//  ContentView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Int = 0
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                switch selectedTab {
                case 0:
                    HomeView()
                case 1:
                    CalendarView()
                case 2:
                    ToDoView()
                case 3:
                    SettingsView()
                default: HomeView()
                }
                Spacer()
                CustomTabBar(selectedTab: $selectedTab)
                    .padding(.bottom, -10)
            }
            .background(Color.spaceGray.edgesIgnoringSafeArea(.all))
        }
    }
}

//#Preview {
//    ContentView()
//        .preferredColorScheme(.dark)
//}
