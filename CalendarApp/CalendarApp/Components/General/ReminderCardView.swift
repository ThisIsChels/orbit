//
//  ReminderCardView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/14/25.
//

import SwiftUI

struct ReminderCardView: View {
    var title: String
    @Binding var isCompleted: Bool
    var reminderTime: String?
    var categoryColor: Color

    @State private var showDetails = false
    @State private var isPressed = false

    var body: some View {
        HStack(spacing: 20) {

            // Completion Circle
            Button {
                isCompleted.toggle()
            } label: {
                ZStack {
                    Circle()
                        .stroke(categoryColor, lineWidth: 3)
                        .frame(width: 25, height: 25)

                    if isCompleted {
                        Circle()
                            .fill(categoryColor)
                            .frame(width: 12, height: 12)
                    }
                }
            }
            .buttonStyle(.plain)

            // Title
            Text(title)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(Color.moonBeige)

            Spacer()

            // Optional reminder time
            if let time = reminderTime {
                Text(time)
                    .font(.system(size: 15))
                    .foregroundColor(Color.moonBeige)
            }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, 15)
        .frame(width: 364, height: 62)
        .background(
            Capsule()
                .fill(Color.spaceGray)
        )
        .overlay(
            Capsule()
                .stroke(Color.black, lineWidth: 1)
        )
        .scaleEffect(isPressed ? 1.03 : 1.0)
        .onTapGesture {
            isPressed = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
                isPressed = false
                showDetails = true
            }
        }
        .animation(.spring(response: 0.25, dampingFraction: 0.6), value: isPressed)
        .sheet(isPresented: $showDetails) { ItemDetailsView() }
    }
}

//#Preview {
//    VStack(spacing: 20) {
//        ReminderCardView(
//            title: "Buy groceries",
//            isCompleted: .constant(false),
//            reminderTime: "5:00 PM",
//            categoryColor: Color.moonBeige
//        )
//        ReminderCardView(
//            title: "Finish assignment",
//            isCompleted: .constant(true),
//            reminderTime: nil,
//            categoryColor: Color.moonBeige
//        )
//    }
//    .padding()
//    .background(Color.black)
//}
