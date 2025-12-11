//
//  NewReminderView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct NewReminderView: View {
    @Binding var title: String
    @Binding var notifyDate: Date
    @Binding var notes: String
    @Binding var priority: String
    
    @State private var notifyTime: Date = Date()
    @State private var url: String = ""
    @State private var isCreatingCategory: Bool = false
    @State private var selectedCategoryName: String = "None"
    @State private var selectedColor: Color = .moonBeige
    @State private var displayOption: String = "Title"
    @State private var categoryName: String = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                TitleSection(
                    title: $title,
                    location: .constant(""),
                    showLocationField: false
                )

                SingleDateTimeSection(
                    date: $notifyDate,
                    time: $notifyTime,
                    label: "Notify"
                )
                
                PrioritySection(
                    priority: $priority
                )
                
                CategorySection(
                    isCreatingCategory: $isCreatingCategory,
                    selectedCategoryName: $selectedCategoryName,
                    selectedColor: $selectedColor,
                    displayOption: $displayOption,
                    categoryName: $categoryName
                )

                URLandNotesSection(
                    url: $url,
                    notes: $notes
                )
            }
            .padding(.top, 12)
        }
        .background(Color.spaceGray)
        .onAppear {
            notifyTime = notifyDate
        }
        .onChange(of: notifyTime) { oldValue, newValue in
            // Update notifyDate with time
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: notifyDate)
            let timeComponents = calendar.dateComponents([.hour, .minute], from: newValue)
            components.hour = timeComponents.hour
            components.minute = timeComponents.minute
            notifyDate = calendar.date(from: components) ?? notifyDate
        }
    }
}

//#Preview {
//    @State var title = ""
//    @State var notifyDate = Date()
//    @State var notes = ""
//    @State var priority = "None"
//
//    NewReminderView(
//        title: $title,
//        notifyDate: $notifyDate,
//        notes: $notes,
//        priority: $priority
//    )
//    .preferredColorScheme(.dark)
//}
