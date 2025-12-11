//
//  TaskCardView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/14/25.
//

import SwiftUI

struct TaskCardView: View {
    var accentColor: Color
    var title: String
    var dueTime: String?
    var statusText: String
    var noteText: String?
    
    @State private var showDetails = false
    @State private var isPressed = false

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {

            // Top row: circle + title + time (mirrors EventCardView)
            HStack(spacing: 15) {
                Circle()
                    .strokeBorder(accentColor, lineWidth: 3)
                    .frame(width: 25, height: 25)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color.moonBeige)
                }

                Spacer()

                if let dueTime = dueTime {
                    Text(dueTime)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color.moonBeige)
                }
            }

            // Status row
            HStack(alignment: .center, spacing: 10) {
                Image(systemName: "rays")
                    .frame(width: 25, alignment: .center)
                    .foregroundColor(Color.moonBeige)

                Text(statusText)
                    .font(.system(size: 17))
                    .foregroundColor(Color.moonBeige)
            }

            // Notes row
            if let noteText = noteText {
                HStack(alignment: .center, spacing: 10) {
                    Image(systemName: "note.text")
                        .frame(width: 25, alignment: .center)
                        .foregroundColor(Color.moonBeige)

                    Text(noteText)
                        .font(.system(size: 17))
                        .foregroundColor(Color.moonBeige)
                }
            }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 15)
        .frame(width: 364, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.spaceGray)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 25)
                .stroke(Color.black, lineWidth: 1)
        )
        .onTapGesture {
            isPressed = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                isPressed = false
                showDetails = true
            }
        }
        .scaleEffect(isPressed ? 1.03 : 1.0)
        .animation(.spring(response: 0.25, dampingFraction: 0.6), value: isPressed)
        .sheet(isPresented: $showDetails) {
            ItemDetailsView()
        }
    }
}

//#Preview {
//    TaskCardView(
//        accentColor: .pink,
//        title: "Assignment 2",
//        dueTime: "11:59 PM",
//        statusText: "In progress",
//        noteText: "Submit via Moodle",
//    )
//    .padding()
//
//    TaskCardView(
//        accentColor: .yellow,
//        title: "Final Exam",
//        dueTime: "11:59 PM",
//        statusText: "Not started"
//    )
//}
