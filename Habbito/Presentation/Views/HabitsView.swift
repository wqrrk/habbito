//
//  HabitsView.swift
//  Habbito
//
//  Created by Wark on 24.04.2026.
//

import SwiftUI
import SwiftData

struct HabitsView: View {
    @Query(sort: \Habit.orderIndex) private var habits: [Habit]
    @State private var isAddingHabitView: Bool = false
    @State private var viewModel = HabitViewModel()
    
    @Environment(\.modelContext) private var context
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HeatMapView()
                    .padding(.vertical)

                List {
                    Section(header: Text("To-do")) {
                        let filteredHabits = habits.filter { !viewModel.isCompletedToday($0) }
                        ForEach(filteredHabits) { habit in
                            NavigationLink {
                                DetailEditView(habit: habit)
                            } label: {
                                CardView(habit: habit)
                                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                            }
                        }
                        .onDelete { indices in
                            for index in indices {
                                let habit = filteredHabits[index]
                                context.delete(habit)
                                saveContext()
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
                                saveContext()
                            }
                        }
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isAddingHabitView = true
                    } label : {
                        Image(systemName: "plus")
                    }
                }
            }
        }
        .sheet(isPresented: $isAddingHabitView) {
            HabitAddView()
        }
    }
    private func saveContext() {
        try? context.save()
        //TODO implement error handling
    }
}

#Preview(traits: .habitSampleData) {
    HabitsView()
}
