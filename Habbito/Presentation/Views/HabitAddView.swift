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
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Habit Info")) {
                    HStack {
                        TextField("Title", text: $title)
                    }
                }
            }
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
                }
            }
        }
    }
    private func saveHabit() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedTitle.isEmpty else {
            return
        }
        
        let habit = Habit(title: title)
        context.insert(habit)
        dismiss()
        
        do {
            try context.save()
        } catch {
            print(error)
        }
    }
}

#Preview(traits: .habitSampleData) {
    HabitAddView()
}
