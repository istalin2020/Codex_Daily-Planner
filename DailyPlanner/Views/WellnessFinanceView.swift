import SwiftUI

struct WellnessFinanceView: View {
    @EnvironmentObject private var store: PlannerStore

    @State private var waterInput = "250"

    var body: some View {
        NavigationStack {
            Form {
                Section("Food Tracker") {
                    TextField("Breakfast", text: binding(\\.breakfast))
                    TextField("Lunch", text: binding(\\.lunch))
                    TextField("Dinner", text: binding(\\.dinner))
                }

                Section("Health & Fitness") {
                    Stepper(value: binding(\\.exerciseMinutes), in: 0...300, step: 5) {
                        Text("Exercise Minutes: \(store.selectedPlan.exerciseMinutes)")
                    }
                }

                Section("Water Tracker") {
                    HStack {
                        TextField("ml", text: $waterInput)
                            .keyboardType(.numberPad)
                        Button("Add") {
                            guard let ml = Int(waterInput), ml > 0 else { return }
                            store.updateSelectedPlan { plan in
                                plan.waterEntries.append(WaterEntry(amountML: ml))
                            }
                        }
                    }
                    Text("Total: \(store.selectedPlan.totalWaterML) ml")
                }

                Section("Finance") {
                    TextField("Expense", value: binding(\\.expense), format: .number)
                        .keyboardType(.decimalPad)
                    TextField("Money Deposited for Future", value: binding(\\.depositedForFuture), format: .number)
                        .keyboardType(.decimalPad)
                }

                Section("Notes") {
                    TextField("Today's Notes", text: binding(\\.notes), axis: .vertical)
                    TextField("Notes for Tomorrow", text: binding(\\.notesForTomorrow), axis: .vertical)
                }

                Section("Rate Your Day") {
                    RatingRow(title: "Productivity", value: binding(\\.rating.productivity))
                    RatingRow(title: "Mood", value: binding(\\.rating.mood))
                    RatingRow(title: "Health", value: binding(\\.rating.health))
                }
            }
            .navigationTitle("Wellness & Finance")
        }
    }

    private func binding<T>(_ keyPath: WritableKeyPath<DailyPlan, T>) -> Binding<T> {
        Binding(
            get: { store.selectedPlan[keyPath: keyPath] },
            set: { newValue in
                store.updateSelectedPlan { plan in
                    plan[keyPath: keyPath] = newValue
                }
            }
        )
    }
}

private struct RatingRow: View {
    let title: String
    @Binding var value: Int

    var body: some View {
        HStack {
            Text(title)
            Spacer()
            ForEach(1...5, id: \.self) { idx in
                Button {
                    value = idx
                } label: {
                    Image(systemName: idx <= value ? "star.fill" : "star")
                        .foregroundStyle(.yellow)
                }
            }
        }
    }
}
