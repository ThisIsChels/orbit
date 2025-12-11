//
//  DaySummaryView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/26/25.
//


import SwiftUI

struct DaySummaryView: View {
    @Binding var selectedPage: Int
    
    // REAL counts passed from HomeView
    let reminderCount: Int
    let eventCount: Int
    let taskCount: Int

    var body: some View {
        ZStack {

            // Optional background large circle
            Circle()
                .stroke(Color.black, lineWidth: 2)
                .frame(width: 366, height: 366)
                .offset(x: -120, y: -90)

            // MARK: - Summary Circles with REAL counts
            SummaryCountCircle(count: reminderCount, label: "Reminders", isSelected: selectedPage == 0)
                .scaleEffect(selectedPage == 0 ? 1.2 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: selectedPage)
                .offset(x: -124.34, y: 95.66)

            SummaryCountCircle(count: eventCount, label: "Events", isSelected: selectedPage == 1)
                .scaleEffect(selectedPage == 1 ? 1.2 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: selectedPage)
                .offset(x: 5.58, y: 40.58)

            SummaryCountCircle(count: taskCount, label: "Tasks", isSelected: selectedPage == 2)
                .scaleEffect(selectedPage == 2 ? 1.2 : 1.0)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: selectedPage)
                .offset(x: 60.35, y: -69.42)

            // MARK: - pinned categories (using your existing PinnedCategory view)
            PinnedCategory(color: .yellow, icon: "briefcase")
                .offset(x: 133, y: -2)

            PinnedCategory(color: .pink, icon: "birthday.cake")
                .offset(x: 91, y: 101)

            PinnedCategory(color: .blue, icon: "face.smiling")
                .offset(x: -25, y: 145)

            // MARK: - Date spiral placeholder
            DateTimeCircle()
                .offset(x: -110, y: -80)
        }
        .frame(maxWidth: .infinity)
    }
}

// REMOVE EVERYTHING BELOW THIS LINE - These structs already exist in other files
// Keep only the DaySummaryView struct above

#Preview {
    DaySummaryView(
        selectedPage: .constant(1),
        reminderCount: 3,
        eventCount: 5,
        taskCount: 2
    )
    .background(Color.spaceGray)
    .preferredColorScheme(.dark)
}
