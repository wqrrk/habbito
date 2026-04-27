//
//  HabbitoApp.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//

import SwiftUI
import SwiftData

@main
struct HabbitoApp: App {
    var body: some Scene {
        WindowGroup {
            HabitsView()
        }
        .modelContainer(for: Habit.self)
    }
}
