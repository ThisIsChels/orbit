//
//  NewEventView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct NewEventView: View {
    @Binding var title: String
    @Binding var location: String
    @Binding var isAllDay: Bool
    @Binding var startDate: Date
    @Binding var endDate: Date
    @Binding var notes: String
    @Binding var selectedColor: Color
    
    // Local time state variables
    @State private var startTime: Date = Date()
    @State private var endTime: Date = Date().addingTimeInterval(3600)
    @State private var travelTime: String = "None"
    @State private var repeatOption: String = "Never"
    @State private var categoryName: String = ""
    @State private var displayOption: String = "Title"
    @State private var isCreatingCategory = false
    @State private var selectedCategoryName: String = "None"
    @State private var alertOption: String = "None"
    @State private var url: String = ""
    
    let defaultCategories: [(name: String, color: Color)] = [
        ("None", Color.moonBeige),
        ("Work", .yellow),
        ("Personal", .pink)
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                TitleSection(
                    title: $title,
                    location: $location,
                    showLocationField: true
                )

                DateSection(
                    isAllDay: $isAllDay,
                    startDate: $startDate,
                    startTime: $startTime,
                    endDate: $endDate,
                    endTime: $endTime,
                )

                CategorySection(
                    isCreatingCategory: $isCreatingCategory,
                    selectedCategoryName: $selectedCategoryName,
                    selectedColor: $selectedColor,
                    displayOption: $displayOption,
                    categoryName: $categoryName
                )

                AlertSection(
                    alertOption: $alertOption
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
            // Initialize times from dates
            startTime = startDate
            endTime = endDate
        }
        .onChange(of: startTime) { oldValue, newValue in
            // Update startDate with time
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: startDate)
            let timeComponents = calendar.dateComponents([.hour, .minute], from: newValue)
            components.hour = timeComponents.hour
            components.minute = timeComponents.minute
            startDate = calendar.date(from: components) ?? startDate
        }
        .onChange(of: endTime) { oldValue, newValue in
            // Update endDate with time
            let calendar = Calendar.current
            var components = calendar.dateComponents([.year, .month, .day], from: endDate)
            let timeComponents = calendar.dateComponents([.hour, .minute], from: newValue)
            components.hour = timeComponents.hour
            components.minute = timeComponents.minute
            endDate = calendar.date(from: components) ?? endDate
        }
    }
}

//#Preview {
//    @State var title = ""
//    @State var location = ""
//    @State var isAllDay = false
//    @State var startDate = Date()
//    @State var endDate = Date().addingTimeInterval(3600)
//    @State var notes = ""
//    @State var selectedColor = Color.blue
//
//    NewEventView(
//        title: $title,
//        location: $location,
//        isAllDay: $isAllDay,
//        startDate: $startDate,
//        endDate: $endDate,
//        notes: $notes,
//        selectedColor: $selectedColor
//    )
//    .background(Color.spaceGray)
//    .preferredColorScheme(.dark)
//}
