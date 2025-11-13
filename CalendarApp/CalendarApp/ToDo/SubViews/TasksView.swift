//
//  TasksView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/4/25.
//

import SwiftUI

struct TasksView: View {
    @State private var tasks: [String] = ["Buy groceries", "Finish report", "Call dentist"]
    @State private var newTask = ""
    
    var body: some View {
        VStack {
            // Add new task
            HStack {
                TextField("Add a new task...", text: $newTask)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                
                Button(action: addTask) {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                        .foregroundColor(.appText)
                }
            }
            .padding(.horizontal)
            
            // Tasks list
            List {
                ForEach(tasks, id: \.self) { task in
                    HStack {
                        Image(systemName: "circle")
                            .foregroundColor(.appText)
                        Text(task)
                            .foregroundColor(.appText)
                        Spacer()
                    }
                    .padding(.vertical, 4)
                }
                .onDelete(perform: deleteTask)
            }
            .listStyle(PlainListStyle())
        }
    }
    
    private func addTask() {
        guard !newTask.isEmpty else { return }
        tasks.append(newTask)
        newTask = ""
    }
    
    private func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}

#Preview {
    TasksView()
}
