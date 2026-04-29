//
//  HabitsView.swift
//  Habbito
//
//  Created by Wark on 24.04.2026.
//

import SwiftUI
import SwiftData

struct HabitsView: View {
    @Query(sort: \Habit.title) private var habits: [Habit]
    @State private var isAddingHabitView: Bool = false
    @State private var viewModel = HabitViewModel()
    
    @Environment(\.modelContext) private var context
    var body: some View {
        NavigationStack {
                List {
                Section(header: Text("To-do")) {
                    let filteredHabits = habits.filter { !viewModel.isCompletedToday($0) }
                    ForEach(filteredHabits) { habit in
                        NavigationLink {
                            DetailEditView(habit: habit)
                        } label: {
                            CardView(habit: habit)
                        }
                    }
                    .onDelete { indices in
                        for index in indices {
                            let habit = filteredHabits[index]
                            context.delete(habit)
                        }
                    }
                }
                Section(header: Text("Done")) {
                    let filteredHabits = habits.filter { viewModel.isCompletedToday($0) }
                    ForEach(filteredHabits) { habit in
                        NavigationLink {
                            DetailEditView(habit: habit)
                        } label: {
                            CardView(habit: habit)
                        }
                    }
                    .onDelete { indices in
                        for index in indices {
                            let habit = filteredHabits[index]
                            context.delete(habit)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isAddingHabitView = true
                    } label : {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationTitle("Habits")
        }
        .sheet(isPresented: $isAddingHabitView) {
            HabitAddView()
        }
    }
}

#Preview(traits: .habitSampleData) {
    HabitsView()
}
