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
    
    @State private var title: String
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    init(habit: Habit) {
        let habitToEdit: Habit
        habitToEdit = habit
        self.habit = habitToEdit
        self.title = habitToEdit.title
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Habit Info")) {
                    HStack {
                        Text("Title")
                    }
                }
                Section {
                    VStack {
                        ForEach(habit.completionDates, id: \.self) { date in
                            Text(date.formatted())
                        }
                    }
                }
            }
            .toolbar {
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
        try? context.save()
    }
}


#Preview(traits: .habitSampleData) {
    @Previewable @Query(sort: \Habit.title) var habits: [Habit]
    DetailEditView(habit: habits[0])
}
