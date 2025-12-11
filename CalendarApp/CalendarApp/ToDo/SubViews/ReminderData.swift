//
//  ReminderData.swift
//  CalendarApp
//
//  Created by Hamze Moktar on 12/10/25.
//


import Foundation
import SwiftData
import SwiftUI

@Model
final class ReminderData {
    @Attribute(.unique) var id: String
    var title: String
    var reminderDate: Date
    var isCompleted: Bool
    var notes: String?
    var priority: String
    var categoryName: String
    var createdAt: Date
    var updatedAt: Date
    
    init(
        id: String = UUID().uuidString,
        title: String,
        reminderDate: Date = Date(),
        isCompleted: Bool = false,
        notes: String? = nil,
        priority: String = "None",
        categoryName: String = "None",
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.reminderDate = reminderDate
        self.isCompleted = isCompleted
        self.notes = notes
        self.priority = priority
        self.categoryName = categoryName
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
    
    var timeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: reminderDate)
    }
}
