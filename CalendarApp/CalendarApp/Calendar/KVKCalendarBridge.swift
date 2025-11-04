//
//  KVKCalendarBridge.swift
//  CalendarApp
//
//  Created by Chelsey LaPointe on 11/3/25.
//

// Import necessary frameworks for SwiftUI, UIKit, and calendar/event handling
import SwiftUI
import KVKCalendar
import UIKit
import EventKit

// This struct bridges the UIKit-based KVKCalendarView into SwiftUI using UIViewRepresentable.
// It allows embedding a UIKit calendar view inside SwiftUI views, managing its lifecycle and updates.
struct KVKCalendarBridge: UIViewRepresentable {
    // Frame to define the size and position of the calendar view
    let frame: CGRect
    // The calendar display type (month, week, day, etc.), defaulting to month view
    var type: CalendarType = .month

    // Create and return the Coordinator instance which acts as delegate and data source for the calendar
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    // Create and configure the KVKCalendarView UIKit view
    func makeUIView(context: Context) -> KVKCalendarView {
        // Initialize a default style object for the calendar appearance
        var style = Style()
        style.timeSystem = .twelve // Use 12-hour time system for simplicity and user familiarity

        // Instantiate the calendar view with the given frame
        let calendarView = KVKCalendarView(frame: frame)
        // Apply the style configuration to the calendar view
        calendarView.style = style
        // Assign the coordinator as the data source to provide events to display
        calendarView.dataSource = context.coordinator
        // Assign the coordinator as the delegate to handle user interactions
        calendarView.delegate = context.coordinator
        // Keep a weak reference to the calendarView in the coordinator for callbacks
        context.coordinator.calendarView = calendarView
        // Set the initial calendar type (month/day/etc.) and date to display (defaults to today)
        calendarView.set(type: type, date: Date())
        return calendarView
    }

    // Update the existing calendar view when SwiftUI state changes
    func updateUIView(_ uiView: KVKCalendarView, context: Context) {
        // Update the calendar view's type and date, refreshing the display as needed
        uiView.set(type: type, date: Date())
    }

    // Coordinator class acts as the data source and delegate for the KVKCalendarView,
    // handling event data and user interactions.
    final class Coordinator: NSObject, CalendarDataSource, CalendarDelegate {
        // Weak reference to the calendar view to avoid retain cycles
        weak var calendarView: KVKCalendarView?
        
        // Provide events to display on the calendar.
        // Here, a minimal single event is created for demonstration purposes.
        func eventsForCalendar(systemEvents: [EKEvent]) -> [Event] {
            var e = Event(ID: "demo-1")
            e.title = TextEvent(timeline: "Hello, Orbit 👋")
            e.start = Date()
            e.end = Date().addingTimeInterval(60 * 60) // 1 hour duration
            e.color = Event.Color(UIColor.systemBlue) // Event color styling
            return [e]
        }
        
        // Called when the user selects one or more dates on the calendar.
        // If the current view is month, switch to day view focused on the selected date.
        func didSelectDates(_ dates: [Date], type: CalendarType, frame: CGRect?) {
            guard let date = dates.first else { return }
            if type == .month {
                // Switch calendar to day view for the selected date
                calendarView?.set(type: .day, date: date)
            }
        }

        // Called when the user selects a single date on the calendar.
        // If the current view is month, switch to day view focused on the selected date.
        func didSelectDate(_ date: Date?, type: CalendarType, frame: CGRect?) {
            guard let date else { return }
            if type == .month {
                // Switch calendar to day view for the selected date
                calendarView?.set(type: .day, date: date)
            }
        }
    }
}
