//
//  NewTaskView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct NewTaskView: View {
    @State private var title: String = ""
    @State private var dueDate: Date = Date()
    @State private var dueTime: Date = Date()
    @State private var priority: String = "None"
    @State private var status: String = "None"
    @State private var url: String = ""
    @State private var notes: String = ""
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
                    date: $dueDate,
                    time: $dueTime,
                    label: "Due Date"
                )

                CategorySection(
                    isCreatingCategory: $isCreatingCategory,
                    selectedCategoryName: $selectedCategoryName,
                    selectedColor: $selectedColor,
                    displayOption: $displayOption,
                    categoryName: $categoryName
                )

                PrioritySection(
                    priority: $priority
                )

                StatusSection(
                    status: $status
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
//    NewTaskView()
//        .preferredColorScheme(.dark)
//}
