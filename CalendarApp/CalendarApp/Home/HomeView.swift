//
//  HomeView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @State private var selectedPage: Int = 1
    
    // Database queries
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \CalendarEventData.startDate) private var events: [CalendarEventData]
    @Query(sort: \ReminderData.reminderDate) private var reminders: [ReminderData]
    
    // Today's events
    var todayEvents: [CalendarEventData] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let tomorrow = calendar.date(byAdding: .day, value: 1, to: today)!
        
        return events.filter { event in
            let eventStartsToday = event.startDate >= today && event.startDate < tomorrow
            let eventEndsToday = event.endDate >= today && event.endDate < tomorrow
            let eventSpansToday = event.startDate < today && event.endDate > today
            
            return eventStartsToday || eventEndsToday || eventSpansToday ||
                   (event.allDay && calendar.isDate(event.startDate, inSameDayAs: today))
        }
    }
    
    // Today's reminders
    var todayReminders: [ReminderData] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        let tomorrow = calendar.date(byAdding: .day, value: 1, to: today)!
        
        return reminders.filter { reminder in
            let reminderTime = reminder.reminderDate
            return reminderTime >= today && reminderTime < tomorrow && !reminder.isCompleted
        }
    }
    
    var body: some View {
        ZStack {
            Color.spaceGray
                .ignoresSafeArea()

            VStack {
                DaySummaryView(
                    selectedPage: $selectedPage,
                    reminderCount: todayReminders.count,
                    eventCount: todayEvents.count,
                    taskCount: 2
                )
                .padding(.top, -50)
                
                TabView(selection: $selectedPage) {

                    // MARK: - Reminders Page (Left)
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(todayReminders) { reminder in
                                ReminderCardView(
                                    title: reminder.title,
                                    isCompleted: Binding(
                                        get: { reminder.isCompleted },
                                        set: { newValue in
                                            reminder.isCompleted = newValue
                                            saveReminder(reminder)
                                        }
                                    ),
                                    reminderTime: reminder.timeString,
                                    categoryColor: Color.moonBeige
                                )
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {
                                        deleteReminder(reminder)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                            }
                            
                            if todayReminders.isEmpty {
                                Text("No reminders for today")
                                    .foregroundColor(.moonBeige.opacity(0.7))
                                    .padding(.top, 40)
                            }
                        }
                        .padding(.top, 10)
                    }
                    .tag(0)

                    // MARK: - Events Page (Center)
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(todayEvents) { event in
                                EventCardView(
                                    style: event.allDay ? .allDay : .normal,
                                    categoryColor: event.color,
                                    title: event.title,
                                    startTime: event.allDay ? nil : event.startTimeString,
                                    endTime: event.allDay ? nil : event.endTimeString,
                                    location: event.location,
                                    notes: event.notes
                                )
                            }
                            
                            if todayEvents.isEmpty {
                                // Show demo events if no real events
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
                            }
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
    
    private func saveReminder(_ reminder: ReminderData) {
        do {
            try modelContext.save()
        } catch {
            print("❌ Error updating reminder: \(error)")
        }
    }
    
    private func deleteReminder(_ reminder: ReminderData) {
        modelContext.delete(reminder)
        
        do {
            try modelContext.save()
            print("🗑️ Reminder deleted: \(reminder.title)")
        } catch {
            print("❌ Error deleting reminder: \(error)")
        }
    }
}
