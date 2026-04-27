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
    @State private var isPresentingEditView: Bool = false
    
    @Environment(\.modelContext) private var context
    var body: some View {
        HStack {
            
        }
        
        NavigationStack() {
                List() {
                Section(header: Text("To-do")) {
                    ForEach(habits.filter { !$0.isCompleted }) { habit in
                        NavigationLink {
                            DetailEditView(habit:habit, showsCancelButton: false)
                        } label: {
                            CardView(habit: habit)
                        }
                    }
                    .onDelete { indices in
                        for index in indices {
                            let habit = habits[index]
                            context.delete(habit)
                        }
                    }
                }
                Section(header: Text("Done")) {
                    ForEach(habits.filter {$0.isCompleted }) { habit in
                        NavigationLink {
                            DetailEditView(habit: habit,showsCancelButton: false)
                        } label: {
                            CardView(habit: habit)
                        }
                    }
                    .onDelete { indices in
                        for index in indices {
                            let habit = habits[index]
                            context.delete(habit)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingEditView = true
                    } label : {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationTitle("Habits")
        }
        .sheet(isPresented: $isPresentingEditView) {
            DetailEditView(habit: nil, showsCancelButton: false)
        }
    }
}

#Preview(traits: .habitSampleData) {
    HabitsView()
}
