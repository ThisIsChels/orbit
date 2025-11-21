//
//  HomeView.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 20) {
            
            ZStack {
                Color(Color.spaceGray)
                    .ignoresSafeArea()
                
                // Center circle: Events
                Circle()
                    .fill(Color(.lightGray))
                    .frame(width: 100, height: 100)
                    .overlay(
                        VStack {
                            Text("Events")
                                .font(.caption)
                                .foregroundColor(.white)
                            Text("4")
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(.white)
                        }
                    )
                    .offset(y: 0)
                
                // Top Right: Tasks
                Circle()
                    .strokeBorder(Color.white.opacity(0.8), lineWidth: 1.5)
                    .background(Circle().fill(Color(.darkGray)))
                    .frame(width: 70, height: 70)
                    .overlay(
                        VStack {
                            Text("Tasks")
                                .font(.caption)
                                .foregroundColor(.white)
                            Text("2")
                                .font(.headline)
                                .bold()
                                .foregroundColor(.white)
                        }
                    )
                    .offset(x: 100, y: -100)
                
                // Bottom Left: Reminders
                Circle()
                    .strokeBorder(Color.white.opacity(0.8), lineWidth: 1.5)
                    .background(Circle().fill(Color(.darkGray)))
                    .frame(width: 70, height: 70)
                    .overlay(
                        VStack {
                            Text("Reminders")
                                .font(.caption2)
                                .foregroundColor(.white)
                            Text("1")
                                .font(.headline)
                                .bold()
                                .foregroundColor(.white)
                        }
                    )
                    .offset(x: -100, y: 100)
                
                // Date & Time (top left)
                VStack(spacing: 4) {
                    Text("Wed, Oct 6, 2025")
                    Text("12:17 PM")
                }
                .font(.caption)
                .foregroundColor(.white.opacity(0.9))
                .rotationEffect(.degrees(-30))
                .offset(x: -90, y: -110)
                
                // Extra icons
                Circle()
                    .fill(Color.yellow.opacity(0.8))
                    .frame(width: 60, height: 60)
                    .overlay(Image(systemName: "briefcase.fill").foregroundColor(.white))
                    .offset(x: 130, y: -10)
                
                Circle()
                    .fill(Color.pink.opacity(0.8))
                    .frame(width: 60, height: 60)
                    .overlay(Image(systemName: "birthday.cake.fill").foregroundColor(.white))
                    .offset(x: 40, y: 130)
                
                Circle()
                    .fill(Color.cyan.opacity(0.8))
                    .frame(width: 60, height: 60)
                    .overlay(Image(systemName: "face.smiling").foregroundColor(.white))
                    .offset(x: -80, y: 130)
            }
            .frame(height: 340)
            
            // ======== EVENT LIST SECTION =========
            ScrollView {
                VStack(spacing: 12) {
                    EventCardView(
                        style: .allDay,
                        categoryColor: .pink,
                        title: "Mom's Birthday",
                        startTime: nil,
                        endTime: nil
                    )
                    
                    EventCardView(
                        style: .allDay,
                        categoryColor: .purple,
                        title: "Meeting",
                        startTime: "1:30 PM",
                        endTime: "2:30 PM",
                        location: "Caribou Coffee, Eagan",
                        notes: "Follow up on the project report."
                    )
                    
                    EventCardView(
                        style: .current,
                        categoryColor: .yellow,
                        title: "Meeting",
                        startTime: "1:30 PM",
                        endTime: "2:30 PM",
                        notes: "Follow up on the project report."
                    )
                    
                    EventCardView(
                        style: .normal,
                        categoryColor: .green,
                        title: "Dentist Appointment",
                        startTime: "4:00 PM",
                        endTime: "5:00 PM",
                        location: "Park Dental, Eagan",
                    )
                    
                    EventCardView(
                        style: .normal,
                        categoryColor: .moonBeige,
                        title: "Generic Event",
                        startTime: nil,
                        endTime: nil
                    )
                    
                }
            }
        }
        .background(Color.spaceGray)
    }
}

struct EventCard: View {
    var color: Color
    var title: String
    var start: String
    var end: String?
    var location: String?
    var details: String?
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(color)
                .frame(width: 12, height: 12)
                .padding(.top, 6)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(title)
                        .foregroundColor(.white)
                        .font(.body)
                    Spacer()
                    VStack(alignment: .trailing) {
                        Text(start)
                            .foregroundColor(.white)
                            .font(.callout)
                            .bold()
                        if let end = end {
                            Text(end)
                                .foregroundColor(.white.opacity(0.7))
                                .font(.caption)
                        }
                    }
                }
                if let location = location {
                    HStack(spacing: 4) {
                        Image(systemName: "mappin.and.ellipse")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.6))
                        Text(location)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                if let details = details {
                    Text(details)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                }
            }
        }
        .padding()
        .background(Color(.black).opacity(0.3))
        .cornerRadius(18)
    }
}

//#Preview {
//    HomeView()
//}
