//
//  HabitSampleData.swift
//  Habbito
//
//  Created by Wark on 25.04.2026.
//
import SwiftData
import SwiftUI

struct HabitSampleData: PreviewModifier {

    static func makeSharedContext() async throws -> ModelContainer {
        let container = try ModelContainer(
            for: Habit.self,
            configurations: ModelConfiguration(isStoredInMemoryOnly: true)
        )

        Habit.sampleData.forEach {
            container.mainContext.insert($0)
        }

        return container
    }

    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    @MainActor static var habitSampleData: Self {
        .modifier(HabitSampleData())
    }
}
