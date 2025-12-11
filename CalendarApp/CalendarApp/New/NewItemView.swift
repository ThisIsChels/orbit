//
//  NewItemView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/11/25.
//

import SwiftUI
import SwiftData

struct NewItemView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    @State private var selectedView = "Event"
    let options = ["Event", "Reminder", "Task"]
    
    // Event data
    @State private var eventTitle: String = ""
    @State private var eventLocation: String = ""
    @State private var isAllDay: Bool = false
    @State private var eventStartDate: Date = Date()
    @State private var eventEndDate: Date = Date().addingTimeInterval(3600)
    @State private var eventColorHex: String = "#3498db" // Default blue
    @State private var eventNotes: String = ""
    
    // Reminder data
    @State private var reminderTitle: String = ""
    @State private var reminderDate: Date = Date().addingTimeInterval(3600)
    @State private var reminderNotes: String = ""
    @State private var reminderPriority: String = "None"
    @State private var reminderCategoryName: String = "None"
    
    var body: some View {
        VStack {
            HStack {
                // Close button (left) - FUNCTIONAL
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.moonBeige)
                        .frame(width: 44, height: 44)
                        .background(.black)
                        .clipShape(Circle())
                }

                Spacer()

                Text("New")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.moonBeige)

                Spacer()

                // Save button (right) - NOW FUNCTIONAL
                Button {
                    saveToDatabase()
                } label: {
                    Image(systemName: "checkmark")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.black)
                        .frame(width: 44, height: 44)
                        .background(Color.moonBeige)
                        .clipShape(Circle())
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            
            HStack(spacing: -10) {
                // EVENT button
                Button {
                    withAnimation(.easeInOut(duration: 0.20)) {
                        selectedView = "Event"
                    }
                } label: {
                    Text("Event")
                        .font(.system(size: 16, weight: .medium))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(
                            selectedView == "Event"
                            ? Color.moonBeige
                            : Color.clear
                        )
                        .foregroundColor(selectedView == "Event" ? .black : Color.moonBeige)
                        .clipShape(Capsule())
                        .padding(6)
                }
                
                // REMINDER button
                Button {
                    withAnimation(.easeInOut(duration: 0.20)) {
                        selectedView = "Reminder"
                    }
                } label: {
                    Text("Reminder")
                        .font(.system(size: 16, weight: .medium))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(
                            selectedView == "Reminder"
                            ? Color.moonBeige
                            : Color.clear
                        )
                        .foregroundColor(selectedView == "Reminder" ? .black : Color.moonBeige)
                        .clipShape(Capsule())
                        .padding(6)
                }
                
                // TASK button
                Button {
                    withAnimation(.easeInOut(duration: 0.20)) {
                        selectedView = "Task"
                    }
                } label: {
                    Text("Task")
                        .font(.system(size: 16, weight: .medium))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(
                            selectedView == "Task"
                            ? Color.moonBeige
                            : Color.clear
                        )
                        .foregroundColor(selectedView == "Task" ? .black : Color.moonBeige)
                        .clipShape(Capsule())
                        .padding(6)
                }
            }
            .frame(height: 44)
            .background(Color.semiDeepSpaceGray)
            .clipShape(Capsule())
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            
            ZStack {
                if selectedView == "Event" {
                    NewEventView(
                        title: $eventTitle,
                        location: $eventLocation,
                        isAllDay: $isAllDay,
                        startDate: $eventStartDate,
                        endDate: $eventEndDate,
                        notes: $eventNotes,
                        selectedColor: Binding(
                            get: { Color.fromHex(eventColorHex) },
                            set: { newColor in
                                eventColorHex = newColor.toHex() ?? "#3498db"
                            }
                        )
                    )
                    .transition(.move(edge: .leading))
                }
                if selectedView == "Reminder" {
                    NewReminderView(
                        title: $reminderTitle,
                        notifyDate: $reminderDate,
                        notes: $reminderNotes,
                        priority: $reminderPriority
                    )
                    .transition(.move(edge: .trailing))
                }
                if selectedView == "Task" {
                    NewTaskView()
                        .transition(.move(edge: .trailing))
                }
            }
        }
        .background(Color.spaceGray.ignoresSafeArea())
    }
    
    private func saveToDatabase() {
        switch selectedView {
        case "Event":
            saveEventToDatabase()
        case "Reminder":
            saveReminderToDatabase()
        default:
            break
        }
        dismiss()
    }
    
    private func saveEventToDatabase() {
        // Use the actual values from the form
        let newEvent = CalendarEventData(
            title: eventTitle.isEmpty ? "Untitled Event" : eventTitle,
            startDate: eventStartDate,
            endDate: eventEndDate,
            allDay: isAllDay,
            location: eventLocation.isEmpty ? nil : eventLocation,
            notes: eventNotes.isEmpty ? nil : eventNotes,
            colorHex: eventColorHex
        )
        
        modelContext.insert(newEvent)
        
        do {
            try modelContext.save()
            print("✅ Event '\(eventTitle)' saved to database")
        } catch {
            print("❌ Error saving event: \(error)")
        }
    }
    
    private func saveReminderToDatabase() {
        // Use the actual values from the form
        let newReminder = ReminderData(
            title: reminderTitle.isEmpty ? "Untitled Reminder" : reminderTitle,
            reminderDate: reminderDate,
            notes: reminderNotes.isEmpty ? nil : reminderNotes,
            priority: reminderPriority,
            categoryName: reminderCategoryName
        )
        
        modelContext.insert(newReminder)
        
        do {
            try modelContext.save()
            print("✅ Reminder '\(reminderTitle)' saved to database")
        } catch {
            print("❌ Error saving reminder: \(error)")
        }
    }
}

// Add Color extension to convert to hex (if not already in your project)
extension Color {
    func toHex() -> String? {
        let uiColor = UIColor(self)
        guard let components = uiColor.cgColor.components, components.count >= 3 else {
            return nil
        }
        
        let r = Float(components[0])
        let g = Float(components[1])
        let b = Float(components[2])
        
        return String(format: "#%02lX%02lX%02lX",
                      lroundf(r * 255),
                      lroundf(g * 255),
                      lroundf(b * 255))
    }
}

#Preview {
    NewItemView()
        .preferredColorScheme(.dark)
}
