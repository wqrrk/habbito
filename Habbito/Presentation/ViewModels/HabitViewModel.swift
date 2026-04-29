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
}
//this is a comment
