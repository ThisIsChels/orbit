//
//  NewEventView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/15/25.
//

import SwiftUI

struct NewEventView: View {
    var body: some View {
        ScrollView {
            // Title + Location
            VStack(alignment: .leading, spacing: 8) {
                TextField("Title", text: .constant(""))
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(15)

                TextField("Location or Video Call", text: .constant(""))
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(15)
            }
            .padding(.horizontal)


            // All-day / Date section
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("All-day")
                    Spacer()
                    Toggle("", isOn: .constant(false))
                        .labelsHidden()
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        
                        Text("Starts")
                        Spacer()
                        
                        DatePicker("", selection: .constant(Date()), displayedComponents: .date)
                            .labelsHidden()
                        DatePicker("", selection: .constant(Date()), displayedComponents: .hourAndMinute)
                            .labelsHidden()
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Ends")
                        Spacer()
                        
                        DatePicker("", selection: .constant(Date()), displayedComponents: .date)
                            .labelsHidden()
                        DatePicker("", selection: .constant(Date()), displayedComponents: .hourAndMinute)
                            .labelsHidden()
                    }
                }

                HStack {
                    Text("Travel Time")
                    Spacer()
                    Menu("None") { }
                }

            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(15)
            .padding(.horizontal)


            // Repeat
            HStack {
                Text("Repeat")
                Spacer()
                Menu("Never") { }
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(15)
            .padding(.horizontal)


            // Category Section
            VStack(alignment: .leading, spacing: 12) {

                HStack {
                    Text("Category")
                    Spacer()
                    Menu("New") { }
                }

                TextField("Category Name", text: .constant(""))
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Color")

                    HStack(spacing: 14) {
                        ForEach([
                            Color.white, Color.purple, Color(.systemPink),
                            Color.red, Color.orange, Color.yellow,
                            Color.mint, Color.cyan, Color.green
                        ], id: \.self) { color in
                            Circle()
                                .fill(color)
                                .frame(width: 24, height: 24)
                        }
                    }
                }

                HStack {
                    Text("Display")
                    Spacer()
                    Menu("Title") { }
                }

            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(15)
            .padding(.horizontal)
        }
    }
}

#Preview {
    NewEventView()
}
