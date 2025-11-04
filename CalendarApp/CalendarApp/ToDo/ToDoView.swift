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
//        Text("Tasks and Reminders")
        NavigationStack {
            VStack {
                Picker("Select View", selection: $selectedView) {
                    ForEach(options, id: \.self) { option in
                        Text(option)
                    }
                }
                .pickerStyle(.segmented)
                .padding()
                
                if selectedView == "Tasks" {
                    TasksView()
                } else {
                    RemindersView()
                }
                
                Spacer()
            }
            .navigationTitle(Text("To Do's"))
        }
    }
}

#Preview {
    ToDoView()
}
