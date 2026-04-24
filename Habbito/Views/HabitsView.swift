//
//  HabitsView.swift
//  Habbito
//
//  Created by Wark on 24.04.2026.
//

import SwiftUI

struct HabitsView: View {
    @Binding var habits: [Habit]
    var body: some View {
        NavigationStack() {
            HStack {
                Text("Your current habits")
                    .font(.largeTitle)
                Spacer()
            }
            .padding()
            List() {
                Section(header: Text("To-do")) {
                    ForEach($habits) { $habit in
                        if !habit.isCompleted {
                            CardView(habit: $habit)
                        }
                    }
                }
                
                Section(header: Text("Done")) {
                    ForEach($habits) { $habit in
                        if habit.isCompleted {
                            CardView(habit: $habit)
                        }
                    }
                }
            }
            .listStyle(.plain)
        }
    }
}

#Preview {
    @Previewable @State var habits: [Habit] = Habit.sampleData
    HabitsView(habits: $habits)
}
