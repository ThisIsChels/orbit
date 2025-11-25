//
//  NewEventView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct NewEventView: View {
    @State private var title: String = ""
    @State private var location: String = ""
    @State private var isAllDay: Bool = false
    @State private var startDate: Date = Date()
    @State private var startTime: Date = Date()
    @State private var endDate: Date = Date()
    @State private var endTime: Date = Date()
    @State private var travelTime: String = "None"
    @State private var repeatOption: String = "Never"
    @State private var categoryName: String = ""
    @State private var selectedColor: Color = .white
    @State private var displayOption: String = "Title"
    @State private var isCreatingCategory = false
    @State private var selectedCategoryName: String = "None"
    let defaultCategories: [(name: String, color: Color)] = [
        ("None", Color.moonBeige),
        ("Work", .yellow),
        ("Personal", .pink)
    ]
    @State private var alertOption: String = "None"
    @State private var url: String = ""
    @State private var notes: String = ""
    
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
    }
}

//#Preview {
//    NewEventView()
//        .background(Color.spaceGray)
//        .preferredColorScheme(.dark)
//}
