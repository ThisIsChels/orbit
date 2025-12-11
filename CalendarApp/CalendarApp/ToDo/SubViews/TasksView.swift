//
//  TasksView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/4/25.
//

import SwiftUI

struct TasksView: View {
    
    var body: some View {
        
        // Categories filter
        VStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    Button("All") {}
                        .buttonStyle(PillButtonStyle(color: Color.moonBeige))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.orange))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.blue))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.pink))
                    Button("Category") {}
                        .buttonStyle(PillButtonStyle(color: Color.purple))
                }
                .padding(.horizontal)
            }
            
            // List of tasks
            ScrollView {
                VStack(spacing: 10) {
                    // today
                    Text(Date.now, format: .dateTime.month().day().weekday())
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Color.moonBeige)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 4)
                    
                    TaskCardView(
                        accentColor: .blue,
                        title: "Assignment 2",
                        dueTime: "11:59 PM",
                        statusText: "In progress",
                        noteText: "Submit via Moodle",
                    )
                    
                    // tomorrow
                    Text(Calendar.current.date(byAdding: .day, value: 1, to: Date())!, format: .dateTime.month().day().weekday())
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Color.moonBeige)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 4)
                    
                    TaskCardView(
                        accentColor: .orange,
                        title: "Final Exam",
                        dueTime: "11:59 PM",
                        statusText: "Not started"
                    )
                    
                }
            }
            .foregroundColor(Color.moonBeige)
            .padding()
        }
        .background(Color.spaceGray.ignoresSafeArea())
    }
}

//#Preview {
//    TasksView()
//}
