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
                    Text("Task 1")
                    Text("Task 2")
                    Text("Task 3")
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
