//
//  Habit+Sample.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//

import Foundation

extension Habit {
    static var sampleData: [Habit] {
        [
            Habit(
                title: "Do the dishes",
                orderIndex: 0,
                completionDates: [
                    Date(),
                    Calendar.current.date(byAdding: .day, value: -1, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -2, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -5, to: Date())!
                ]
            ),
            
            Habit(
                title: "Read a book",
                orderIndex: 1,
                completionDates: [
                    Date(),
                    Calendar.current.date(byAdding: .day, value: -1, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -2, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -3, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -4, to: Date())!
                ]
            ),
            
            Habit(
                title: "Go for a walk",
                orderIndex: 2,
                completionDates: [
                    Calendar.current.date(byAdding: .day, value: -2, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -4, to: Date())!,
                    Calendar.current.date(byAdding: .day, value: -8, to: Date())!
                ]
            ),
            
            Habit(
                title: "Learn a new language",
                orderIndex: 3
            )
        ]
    }
}
