//
//  HabitViewModel.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//

import SwiftData
import Foundation

@Observable
class HabitViewModel {
    
    func toggleToday(for habit: Habit) {
        let today = Calendar.current.startOfDay(for: Date())
        if let index = habit.completionDates.firstIndex(where: {Calendar.current.isDate($0, inSameDayAs: today)}) {
            habit.completionDates.remove(at: index)
        } else {
            habit.completionDates.append(today)
        }
    }
    
    func isCompletedToday(_ habit: Habit) -> Bool {
        let today = Calendar.current.startOfDay(for: Date())
        return (habit.completionDates.firstIndex(where: {Calendar.current.isDate($0, inSameDayAs: today)}) != nil)
    }

    func currentStreak(_ habit: Habit) -> Int {
        let calendar = Calendar.current
        
        let completedDays = Set(
            habit.completionDates.map {
                calendar.startOfDay(for: $0)
            }
        )
        
        var streak: Int = 0
        var day = calendar.startOfDay(for: Date())
        
        while completedDays.contains(day) {
            streak += 1
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }
        
        return streak
    }
}

