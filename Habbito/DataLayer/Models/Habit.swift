//
//  Habit.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//
import SwiftUI
import SwiftData

@Model
class Habit {
    var id: UUID
    var orderIndex: Int
    var title: String
    var completionDates: [Date]
    
    init(id: UUID = UUID(), title: String, orderIndex: Int = 0) {
        self.id = id
        self.title = title
        self.completionDates = []
        self.orderIndex = orderIndex
    }
    
    init(id: UUID = UUID(), title: String, orderIndex: Int = 0, completionDates: [Date] = []) {
        self.id = id
        self.title = title
        self.completionDates = completionDates
        self.orderIndex = orderIndex
    }
}
