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
    
    private var streak: Int {
        return viewModel.currentStreak(habit)
    }
    @Environment(\.modelContext) private var context
    var body: some View {
        HStack() {
            VStack(alignment: .leading, spacing: 10) {
                Text(habit.title)
                    .font(.headline)
                HStack {
                    Text("\(streak)")
                    Image(systemName: "flame.fill")
                        .foregroundColor(streakColorByDays(streak: streak))
                }
                .padding(.leading, 5)
            }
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
        .padding(5)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .onDisappear {
            saveChanges()
        }
    }
    
    
    private func saveChanges() {
        try? context.save()
        //TODO implement error handlng
    }
    
    private func streakColorByDays(streak: Int) -> Color {
        switch streak {
        case 1...7:
            return .orange
        case 8... :
            return .red
        default:
            return .gray
        }
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 60)) {
    @Previewable @State var habit = Habit.sampleData[0]
    habit.completionDates = [Date()]
    return CardView(habit: habit)
}
