//
//  EventCardView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/14/25.
//

import SwiftUI

enum EventStyle {
    case normal
    case current
    case allDay
}

struct EventCardView: View {
    var style: EventStyle
    var categoryColor: Color
    var title: String
    var startTime: String?
    var endTime: String?
    var location: String?
    var notes: String?

    @State private var showDetails = false
    @State private var isPressed = false
    
    private var isExpandedAllDay: Bool {
        style == .allDay && (location != nil || notes != nil)
    }
    
    private var isRoundedRect: Bool {
        style == .current || isExpandedAllDay
    }
    
    // MARK: - Dynamic Colors & Styles
    
    private var backgroundColor: Color {
        switch style {
        case .normal:
            return Color(Color.spaceGray)
        case .allDay:
            return Color(Color.spaceGray)
        case .current:
            return Color(Color.semiDeepSpaceGray)
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            
            HStack(spacing: 15) {
                Circle()
                    .fill(categoryColor)
                    .frame(width: 25, height: 25)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color.moonBeige)

                    if let location = location {
                        Text(location)
                            .font(.system(size: 14))
                            .foregroundColor(Color.moonBeige)
                    }
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 5) {
                    // All-day
                    if style == .allDay {
                        VStack(alignment: .trailing, spacing: 5) {
                            Text("all-day")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(Color.moonBeige)
                        }
                    // Normal / Current
                    } else {
                        if let start = startTime {
                            Text(start)
                                .font(.system(size: 14))
                                .fontWeight(.semibold)
                                .foregroundColor(Color.moonBeige)
                        }
                        if let end = endTime {
                            Text(end)
                                .font(.system(size: 14))
                                .foregroundColor(Color.moonBeige)
                        }
                    }
                }
            }
            
            // Current event -> extra details (notes only)
            if style == .current || style == .allDay {
                if let notes = notes {
                    HStack(alignment: .top, spacing: 10) {
                        // Icon centered under the circle
                        Image(systemName: "note.text")
                            .frame(width: 25, alignment: .center)
                            .foregroundColor(Color.moonBeige)

                        // Notes text aligned with the title
                        Text(notes)
                            .foregroundColor(Color.moonBeige)
                            .multilineTextAlignment(.leading)
                    }
                }
            }
        }
        .padding(.horizontal, 15)
        .padding(.vertical, style == .current ? 15 : 15)
        .frame(width: 364)
        .frame(height: isRoundedRect ? nil : 62)
        .background(
            Group {
                if isRoundedRect {
                    RoundedRectangle(cornerRadius: 25).fill(backgroundColor)
                } else {
                    Capsule().fill(backgroundColor)
                }
            }
        )
        .overlay(
            Group {
                if isRoundedRect {
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(
                            style: (style == .allDay
                                ? StrokeStyle(lineWidth: 1, dash: [13])
                                : StrokeStyle(lineWidth: 0))
                        )
                        .foregroundColor(.black)
                } else {
                    Capsule()
                        .stroke(
                            style: (style == .allDay
                                ? StrokeStyle(lineWidth: 1, dash: [13])
                                : StrokeStyle(lineWidth: 1))
                        )
                        .foregroundColor(.black)
                }
            }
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
        .animation(.easeInOut, value: style)
        .sheet(isPresented: $showDetails) { ItemDetailsView() }
    }
}

//#Preview {
//    VStack(spacing: 10) {
//        
//        EventCardView(
//            style: .allDay,
//            categoryColor: .pink,
//            title: "Mom's Birthday",
//            startTime: nil,
//            endTime: nil
//        )
//        .padding(.horizontal)
//        
//        EventCardView(
//            style: .allDay,
//            categoryColor: .purple,
//            title: "Meeting",
//            startTime: "1:30 PM",
//            endTime: "2:30 PM",
//            location: "Caribou Coffee, Eagan",
//            notes: "Follow up on the project report."
//        )
//        .padding(.horizontal)
//        
//        EventCardView(
//            style: .current,
//            categoryColor: .blue,
//            title: "Meeting",
//            startTime: "1:30 PM",
//            endTime: "2:30 PM",
//            location: "Caribou Coffee, Eagan",
//            notes: "Follow up on the project report."
//        )
//        .padding(.horizontal)
//        
//        EventCardView(
//            style: .current,
//            categoryColor: .yellow,
//            title: "Meeting",
//            startTime: "1:30 PM",
//            endTime: "2:30 PM",
//            notes: "Follow up on the project report."
//        )
//        .padding(.horizontal)
//        
//        EventCardView(
//            style: .normal,
//            categoryColor: .green,
//            title: "Dentist Appointment",
//            startTime: "4:00 PM",
//            endTime: "5:00 PM",
//            location: "Park Dental, Eagan",
//        )
//        .padding(.horizontal)
//        
//        EventCardView(
//            style: .normal,
//            categoryColor: .moonBeige,
//            title: "Generic Event",
//            startTime: "12:00 PM",
//            endTime: nil
//        )
//        .padding(.horizontal)
//        
//        EventCardView(
//            style: .normal,
//            categoryColor: .moonBeige,
//            title: "Generic Event",
//            startTime: nil,
//            endTime: nil
//        )
//        .padding(.horizontal)
//    }
//    .padding()
//    .background(Color.spaceGray)
// }
