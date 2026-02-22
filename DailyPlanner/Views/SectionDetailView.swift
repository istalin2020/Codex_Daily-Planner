import SwiftUI

struct SectionDetailView: View {
    @EnvironmentObject private var store: PlannerStore
    let section: PlannerSection

    @State private var showingAddPopup = false
    @State private var newItemTitle = ""

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text(section.rawValue)) {
                    ForEach(store.selectedPlan.itemsBySection[section] ?? []) { item in
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Button {
                                    store.toggleItem(section: section, itemID: item.id)
                                } label: {
                                    Image(systemName: item.isDone ? "checkmark.square.fill" : "square")
                                        .foregroundStyle(item.isDone ? .green : .secondary)
                                }

                                Text(item.title)
                                    .strikethrough(item.isDone)

                                Spacer()
                            }

                            Toggle("Roll over if incomplete", isOn: Binding(
                                get: { item.rolloverToNextDay },
                                set: { _ in store.toggleRollover(section: section, itemID: item.id) }
                            ))
                            .font(.caption)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle(section.rawValue)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Rollover") {
                        store.rolloverUncheckedTasksToNextDay()
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddPopup = true
                    } label: {
                        Label("Add", systemImage: "plus.circle.fill")
                    }
                }
            }
        }
        .sheet(isPresented: $showingAddPopup) {
            NavigationStack {
                Form {
                    TextField("Add a task", text: $newItemTitle)
                }
                .navigationTitle("New Entry")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showingAddPopup = false
                            newItemTitle = ""
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            guard !newItemTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
                            store.addItem(newItemTitle, to: section)
                            newItemTitle = ""
                            showingAddPopup = false
                        }
                    }
                }
            }
            .presentationDetents([.medium])
        }
    }
}
