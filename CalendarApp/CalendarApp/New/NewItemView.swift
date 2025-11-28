//
//  NewItemView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/11/25.
//

import SwiftUI

struct NewItemView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedView = "Event"
    let options = ["Event", "Reminder", "Task"]
    
    var body: some View {
        VStack {
            
            HStack {
                // Close button (left)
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

                // Save button (right)
                Button {
                    // save action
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
            .background(Color.semiDeepSpaceGray)
            .clipShape(Capsule())
            .padding(.horizontal, 20)
            .padding(.vertical, 10)
            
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
        }
        .background(Color.spaceGray.ignoresSafeArea())
    }
}

//#Preview {
//    NewItemView()
//        .preferredColorScheme(.dark)
//}
