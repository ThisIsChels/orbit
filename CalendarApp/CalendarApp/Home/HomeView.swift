//
//  HomeView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct HomeView: View {
    @State private var selectedPage: Int = 1
    var body: some View {
        ZStack {
            Color.spaceGray
                .ignoresSafeArea()

            VStack {
                DaySummaryView(selectedPage: $selectedPage)
                    .padding(.top, -50)
                
                TabView(selection: $selectedPage) {

                    // MARK: - Reminders Page (Left)
                    ScrollView {
                        VStack(spacing: 12) {
                            ReminderCardView(
                                title: "REMINDER",
                                isCompleted: .constant(true),
                                reminderTime: nil,
                                categoryColor: Color.moonBeige
                            )
                            
                            ReminderCardView(
                                title: "REMINDER",
                                isCompleted: .constant(true),
                                reminderTime: nil,
                                categoryColor: Color.moonBeige
                            )
                        }
                        .padding(.top, 10)
                    }
                    .tag(0)

                    // MARK: - Events Page (Center)
                    ScrollView {
                        VStack(spacing: 12) {
                            EventCardView(
                                style: .allDay,
                                categoryColor: .pink,
                                title: "Mom's Birthday",
                                startTime: nil,
                                endTime: nil
                            )

                            EventCardView(
                                style: .allDay,
                                categoryColor: .purple,
                                title: "Meeting",
                                startTime: "1:30 PM",
                                endTime: "2:30 PM",
                                location: "Caribou Coffee, Eagan",
                                notes: "Follow up on the project report."
                            )

                            EventCardView(
                                style: .current,
                                categoryColor: .yellow,
                                title: "Meeting",
                                startTime: "1:30 PM",
                                endTime: "2:30 PM",
                                notes: "Follow up on the project report."
                            )

                            EventCardView(
                                style: .normal,
                                categoryColor: .green,
                                title: "Dentist Appointment",
                                startTime: "4:00 PM",
                                endTime: "5:00 PM",
                                location: "Park Dental, Eagan"
                            )

                            EventCardView(
                                style: .normal,
                                categoryColor: .moonBeige,
                                title: "Generic Event",
                                startTime: nil,
                                endTime: nil
                            )
                        }
                        .padding(.top, 10)
                    }
                    .tag(1)

                    // MARK: - Tasks Page (Right)
                    ScrollView {
                        VStack(spacing: 12) {
                            TaskCardView(
                                accentColor: .pink,
                                title: "Assignment 2",
                                dueTime: "11:59 PM",
                                statusText: "In progress",
                                noteText: "Submit via Moodle",
                            )
                            
                            TaskCardView(
                                accentColor: .yellow,
                                title: "Final Exam",
                                dueTime: "11:59 PM",
                                statusText: "Not started"
                            )
                        }
                        .padding(.top, 10)
                    }
                    .tag(2)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
            }
        }
    }
}

//#Preview {
//    HomeView()
//}
