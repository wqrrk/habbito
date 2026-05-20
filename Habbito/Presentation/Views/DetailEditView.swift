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
        self.habit = habit
        _title = State(initialValue: habit.title)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Habit Info")) {
                    HStack {
                        TextField("Title", text: $title)
                    }
                }
                if !habit.completionDates.isEmpty {
                    Section(header: Text("Completion dates")) {
                        VStack {
                            ForEach(habit.completionDates, id: \.self) { date in
                                Text(date.formatted())
                            }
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
        habit.title = title
        try? context.save()
        //TODO implement error handling
    }
}

#Preview {
     let container = try! ModelContainer(
        for: Habit.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
     )
    
    let habit = Habit(title: "read 10 pages")
    
    habit.completionDates = [
        Calendar.current.date(byAdding: .day, value: -2, to: Date()) ?? Date(),
        Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date(),
        Date()
    ]
    
    container.mainContext.insert(habit)
    
    return DetailEditView(habit: habit)
        .modelContainer(container)
    
}
