//
//  HeatMapView.swift
//  Habbito
//
//  Created by Wark on 19.05.2026.
//

import SwiftUI
import SwiftData

//6x5 = 30 days heatmap
struct HeatMapView: View {
    @Query private var habits: [Habit]
    
    var body: some View {
        HStack {
            Text("May")
                .font(.title)
        }
        VStack {
            ForEach(0..<5) { row in
                HStack {
                    ForEach(0..<6) { column in
                        let dayOffset = getHabitOffset(row: row, column: column)
                        RoundedRectangle(cornerRadius: 5)
                            .frame(width: 15, height: 15)
                            .foregroundStyle(determineColor(dayOffset: dayOffset))
                            .padding(0.5)
                    }
                }
            }
        }
    }
    
    //taking the matrix index and converting it into a vector one
    private func getHabitOffset(row: Int, column: Int) -> Int {
        let index = (row * 6) + column
        return index
    }
    
    //retrieving habits with only the needed date
    private func filterHabitsForDate(dayOffset: Int) -> [Habit] {
        let calendar = Calendar.current
        
        guard let date = calendar.date(byAdding: .day, value: dayOffset, to: Date()) else {
            return []
        }
        
        return habits.filter { $0.completionDates.contains(date) }
    }
    
    //determining a color for one cell
    private func determineColor(dayOffset: Int) -> Color {
        let countMarked = filterHabitsForDate(dayOffset: dayOffset).count
        switch countMarked {
        case 0:
            return .gray
        case 1:
            return .green.opacity(0.5)
        case 2:
            return .green.opacity(0.75)
        case 3:
            return .green.opacity(0.9)
        default:
            return .green
        }
    }
}

#Preview(traits: .habitSampleData, .fixedLayout(width: 300, height: 300)) {
    HeatMapView()
}
