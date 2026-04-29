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
        let today = Date()
        if let index = habit.completionDates.firstIndex(where: {Calendar.current.isDate($0, inSameDayAs: today)}) {
            habit.completionDates.remove(at: index)
        } else {
            habit.completionDates.append(today)
        }
    }
    
    func isCompletedToday(_ habit: Habit) -> Bool {
        let today = Date()
        return (habit.completionDates.firstIndex(where: {Calendar.current.isDate($0, inSameDayAs: today)}) != nil)
    }
    
    func hasStreak(_ habit: Habit) -> Bool {
        var flag = true
        guard !habit.completionDates.isEmpty else {return false}
        for i in 1..<habit.completionDates.count {
            if Calendar.current.isDate(habit.completionDates[i], inSameDayAs: habit.completionDates[i-1]) {
                continue
            } else {
                flag = false
                break
            }
        }
        return flag
    }
}

