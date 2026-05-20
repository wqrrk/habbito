//
//  HabitAddView.swift
//  Habbito
//
//  Created by Wark on 27.04.2026.
//

import SwiftData
import SwiftUI

struct HabitAddView: View {
    @State private var title: String = ""
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    
    @Query(sort: \Habit.orderIndex) private var habits: [Habit]

    private var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Habit Info")) {
                    HStack {
                        TextField("Title", text: $title)
                    }
                }
            }
            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveHabit()
                    }
                    .disabled(trimmedTitle.isEmpty)
                }
            }
        }
    }
    private func saveHabit() {
        guard !trimmedTitle.isEmpty else {
            return
        }

        let nextIndex = (habits.last?.orderIndex ?? -1) + 1
        let habit = Habit(title: trimmedTitle, orderIndex: nextIndex)
        context.insert(habit)
        
        do {
            try context.save()
            dismiss()
        } catch {
            print(error)
        }
    }
}

#Preview(traits: .habitSampleData) {
    HabitAddView()
}
