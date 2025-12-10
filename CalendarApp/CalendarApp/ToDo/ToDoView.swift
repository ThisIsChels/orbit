//
//  ToDoView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct ToDoView: View {
    @State private var selectedView = "Tasks"
    let options = ["Tasks", "Reminders"]
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    HStack(spacing: -10) {
                        // TASKS button
                        Button {
                            withAnimation(.easeInOut(duration: 0.20)) {
                                selectedView = "Tasks"
                            }
                        } label: {
                            Text("Tasks")
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(
                                    selectedView == "Tasks"
                                    ? Color.moonBeige
                                    : Color.clear
                                )
                                .foregroundColor(selectedView == "Tasks" ? .black : Color.moonBeige)
                                .clipShape(Capsule())
                                .padding(6)
                        }
                        
                        // REMINDERS button
                        Button {
                            withAnimation(.easeInOut(duration: 0.20)) {
                                selectedView = "Reminders"
                            }
                        } label: {
                            Text("Reminders")
                                .font(.system(size: 16, weight: .medium))
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .background(
                                    selectedView == "Reminders"
                                    ? Color.moonBeige
                                    : Color.clear
                                )
                                .foregroundColor(selectedView == "Reminders" ? .black : Color.moonBeige)
                                .clipShape(Capsule())
                                .padding(6)
                        }
                    }
                    .frame(width: 220, height: 44)
                    .background(Color.deepSpaceGray)
                    .overlay(
                        Capsule().stroke(Color.black, lineWidth: 1.5)
                    )
                    .clipShape(Capsule())
                    
                    Spacer()
                    
                    FilterSearchToggle()
                }
                .padding()
                
                ZStack {
                    if selectedView == "Tasks" {
                        TasksView()
                            .transition(.move(edge: .leading))
                    } else {
                        RemindersView()
                            .transition(.move(edge: .trailing))
                    }
                }
                .gesture(
                    DragGesture()
                        .onEnded { value in
                            // Swipe left → Tasks → Reminders
                            if value.translation.width < -50 && selectedView == "Tasks" {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    selectedView = "Reminders"
                                }
                            }
                            // Swipe right → Reminders → Tasks
                            if value.translation.width > 50 && selectedView == "Reminders" {
                                withAnimation(.easeInOut(duration: 0.25)) {
                                    selectedView = "Tasks"
                                }
                            }
                        }
                )
                
                Spacer()
            }
            .background(Color.spaceGray.ignoresSafeArea())
        }
    }
}

//#Preview {
//    ToDoView()
//}
