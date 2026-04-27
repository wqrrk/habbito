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
            Habit(title: "Do the dishes",
                  isCompleted: false),
            Habit(title: "Read a book",
                  isCompleted: true),
            Habit(title: "Go for a walk",
                  isCompleted: false),
            Habit(title: "Learn a new language",
                  isCompleted: false)
        ]
    }
}
