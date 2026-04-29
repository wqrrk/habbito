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
    
    @State private var viewModel = HabitViewModel()
    @Bindable var habit: Habit
    
    var body: some View {
        HStack() {
            Text(habit.title)
                .font(.headline)
            Spacer()
            Button() {
                withAnimation(.easeInOut(duration: 0.25)) {
                    viewModel.toggleToday(for: habit)
                }
            } label: {
                ZStack {
                    Circle()
                        .fill(viewModel.isCompletedToday(habit) ? Color.green : Color.gray)
                        .frame(width: 30, height: 30)
                    if viewModel.isCompletedToday(habit) {
                        Image(systemName: "checkmark")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
                .padding()
            }
            .buttonStyle(.plain)
        }
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 60)) {
    @Previewable @State var habit = Habit.sampleData[0]
    habit.completionDates = [Date()]
    return CardView(habit: habit)
}
