//
//  CardView.swift
//  Habbito
//
//  Created by Wark on 23.04.2026.
//

import SwiftUI
import SwiftData
import Foundation

struct CardView: View {
    @Bindable var habit: Habit
    @State private var isDone: Bool = false
    
    var body: some View {
        HStack() {
            Text(habit.title)
                .font(.headline)
            Spacer()
            Button() {
                habit.isCompleted.toggle()
                if habit.isCompleted {
                    habit.completionDate = Date.now
                } else {
                    habit.completionDate = nil
                }
            } label: {
                habit.isCompleted ? Image(systemName: "checkmark.square") : Image(systemName: "square")
            }
            .controlSize(.regular)
            .buttonStyle(.borderedProminent)
            .tint(habit.isCompleted ? .gray : .green)
        }
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 60)) {
    @Previewable @State var habit = Habit.sampleData[0]
    CardView(habit: (Habit.sampleData[0]))
}
