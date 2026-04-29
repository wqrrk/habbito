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
    var title: String
    var completionDates: [Date]
    
    init(id: UUID = UUID(), title: String){
        self.id = id
        self.title = title
        self.completionDates = []
    }
}
