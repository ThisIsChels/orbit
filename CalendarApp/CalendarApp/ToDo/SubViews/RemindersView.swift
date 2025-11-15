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
        VStack(spacing: 20) {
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
            Spacer()
        }
        .padding()
        .background(Color.spaceGray)
    }
}

#Preview {
    RemindersView()
        .preferredColorScheme(.dark)
}
