//
//  DetailEditView.swift
//  Habbito
//
//  Created by Wark on 25.04.2026.
//
import SwiftData
import SwiftUI

struct DetailEditView: View {
    let habit: Habit
    let showsCancelButton: Bool
    
    @State private var title: String
    @State private var isCreatingNewHabit: Bool
    
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    init(habit: Habit?, showsCancelButton: Bool) {
        let habitToEdit: Habit
        if let habit {
            habitToEdit = habit
            isCreatingNewHabit = false
        } else {
            habitToEdit = Habit(title: "", isCompleted: false)
            isCreatingNewHabit = true
        }
        self.habit = habitToEdit
        self.title = habitToEdit.title
        self.showsCancelButton = showsCancelButton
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
            .toolbar {
                if showsCancelButton {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveEdits()
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func saveEdits() {
        habit.title = title
        if isCreatingNewHabit {
            context.insert(habit)
        }
        try? context.save()
    }
}


#Preview(traits: .habitSampleData) {
    DetailEditView(habit: nil, showsCancelButton: true)
}
