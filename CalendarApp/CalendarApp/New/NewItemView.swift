//
//  NewItemView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/11/25.
//

import SwiftUI

struct NewItemView: View {
    @State private var selectedView = "Event"
    let options = ["Event", "Reminder", "Task"]
    
    var body: some View {
        HStack(spacing: -10) {
            // TASKS button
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
            
            // REMINDERS button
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
        .background(Color.deepSpaceGray)
        .overlay(
            Capsule().stroke(Color.black, lineWidth: 1.5)
        )
        .clipShape(Capsule())
        .padding()
        .background(Color.spaceGray.ignoresSafeArea())
        
        ZStack {
            if selectedView == "Event" {
                NewEventView()
                    .transition(.move(edge: .leading))
            }
            if selectedView == "Reminder" {
                NewReminderView()
                    .transition(.move(edge: .trailing))
            }
            if selectedView == "Task" {
                NewTaskView()
                    .transition(.move(edge: .trailing))
            }
        }
//        .gesture(
//            DragGesture()
//                .onEnded { value in
//                    // Swipe left → Tasks → Reminders
//                    if value.translation.width < -50 && selectedView == "Event" {
//                        withAnimation(.easeInOut(duration: 0.25)) {
//                            selectedView = "Reminder"
//                        }
//                    }
//                    // Swipe right → Reminders → Tasks
//                    if value.translation.width > 50 && selectedView == "Reminder" {
//                        withAnimation(.easeInOut(duration: 0.25)) {
//                            selectedView = "Event"
//                        }
//                    }
//                }
//        )
        
        Spacer()
    }
}

#Preview {
    NewItemView()
}
