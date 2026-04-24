//
//  HabbitoApp.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//

import SwiftUI

@main
struct HabbitoApp: App {
    @State var habits: [Habit] = Habit.sampleData
    var body: some Scene {
        WindowGroup {
            HabitsView(habits: $habits)
        }
    }
}
