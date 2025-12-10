//
//  RemindersView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/4/25.
//

import SwiftUI

struct RemindersView: View {
    @State private var reminder1Done = false
    @State private var reminder2Done = true

    var body: some View {
        
        // Categories filter
        VStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    Button("All") {}
                        .buttonStyle(PillButtonStyle(color: Color.moonBeige))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.pink))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.blue))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.green))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.purple))
                }
                .padding(.horizontal)
            }
            
            // List of reminders
            ScrollView {
                VStack(spacing: 10) {
                    ReminderCardView(
                        title: "Buy groceries",
                        isCompleted: $reminder1Done,
                        reminderTime: "5:00 PM",
                        categoryColor: Color.moonBeige
                    )
                    ReminderCardView(
                        title: "Finish assignment",
                        isCompleted: $reminder2Done,
                        reminderTime: nil,
                        categoryColor: Color.moonBeige
                    )
                }
            }
            .padding()
        }
        .background(Color.spaceGray.ignoresSafeArea())
    }
}

//#Preview {
//    RemindersView()
//}
