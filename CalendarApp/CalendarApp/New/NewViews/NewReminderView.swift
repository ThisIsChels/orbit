//
//  NewReminderView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct NewReminderView: View {
    @State private var title: String = ""
    @State private var url: String = ""
    @State private var notes: String = ""
    @State private var notifyDate: Date = Date()
    @State private var notifyTime: Date = Date()
    @State private var isCreatingCategory: Bool = false
    @State private var selectedCategoryName: String = "None"
    @State private var selectedColor: Color = .moonBeige
    @State private var displayOption: String = "Title"
    @State private var categoryName: String = ""
    @State private var priority: String = "None"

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
    }
}

//#Preview {
//    NewReminderView()
//        .preferredColorScheme(.dark)
//}
