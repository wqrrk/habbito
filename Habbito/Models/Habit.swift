//
//  Habit.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//
import SwiftUI
import SwiftData

@Model
class Habit: Identifiable {
    var id: UUID
    var title: String
    var isCompleted: Bool
    var completionDate: Date?
    
    init(id: UUID = UUID(), title: String, isCompleted: Bool = false, completionDate: Date? = nil){
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.completionDate = completionDate
    }
}
