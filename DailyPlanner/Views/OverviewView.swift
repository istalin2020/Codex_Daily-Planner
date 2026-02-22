import SwiftUI

struct OverviewView: View {
    @EnvironmentObject private var store: PlannerStore

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 14) {
                    ForEach(PlannerSection.allCases) { section in
                        PlannerCard(title: section.rawValue, icon: section.systemImage) {
                            let items = store.selectedPlan.itemsBySection[section] ?? []
                            if items.isEmpty {
                                Text("No entries yet.")
                                    .font(.callout)
                                    .foregroundStyle(.secondary)
                            } else {
                                ForEach(items.prefix(4)) { item in
                                    HStack {
                                        Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                                            .foregroundStyle(item.isDone ? .green : .secondary)
                                        Text(item.title)
                                            .lineLimit(1)
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                }
                            }
                        }
                    }

                    PlannerCard(title: "Health & Fitness", icon: "heart") {
                        Text("Exercise: \(store.selectedPlan.exerciseMinutes) mins")
                        Text("Water: \(store.selectedPlan.totalWaterML) ml")
                    }

                    PlannerCard(title: "Food Tracker", icon: "fork.knife") {
                        Text("Breakfast: \(store.selectedPlan.breakfast)")
                        Text("Lunch: \(store.selectedPlan.lunch)")
                        Text("Dinner: \(store.selectedPlan.dinner)")
                    }

                    PlannerCard(title: "Notes", icon: "note.text") {
                        Text(store.selectedPlan.notes.isEmpty ? "No notes." : store.selectedPlan.notes)
                    }

                    PlannerCard(title: "Notes for Tomorrow", icon: "sunrise") {
                        Text(store.selectedPlan.notesForTomorrow.isEmpty ? "No notes." : store.selectedPlan.notesForTomorrow)
                    }

                    PlannerCard(title: "Expense Tracker", icon: "indianrupeesign.circle") {
                        Text("Expense: \(store.selectedPlan.expense, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                        Text("Deposited: \(store.selectedPlan.depositedForFuture, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    }

                    PlannerCard(title: "Rate your Day", icon: "star.fill") {
                        Text("Productivity: \(store.selectedPlan.rating.productivity)/5")
                        Text("Mood: \(store.selectedPlan.rating.mood)/5")
                        Text("Health: \(store.selectedPlan.rating.health)/5")
                    }
                }
                .padding()
            }
            .navigationTitle("Daily Planner Overview")
        }
    }
}

private struct PlannerCard<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.headline)

            content
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(Color.gray.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}
