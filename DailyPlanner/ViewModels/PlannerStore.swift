import Foundation

final class PlannerStore: ObservableObject {
    @Published var selectedDate: Date
    @Published private(set) var plans: [String: DailyPlan]

    private let calendar: Calendar
    private let persistenceKey = "daily-planner-store-v1"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(calendar: Calendar = .current) {
        self.calendar = calendar
        let today = calendar.startOfDay(for: Date())
        selectedDate = today

        if let data = UserDefaults.standard.data(forKey: persistenceKey),
           let decoded = try? decoder.decode([String: DailyPlan].self, from: data) {
            plans = decoded
        } else {
            plans = [:]
        }

        ensurePlanExists(for: today)
    }

    var selectedPlan: DailyPlan {
        get {
            ensurePlanExists(for: selectedDate)
            return plans[key(for: selectedDate)] ?? .empty(for: selectedDate)
        }
        set {
            plans[key(for: selectedDate)] = newValue
            persist()
        }
    }

    var dateStrip: [Date] {
        (-90...90).compactMap { calendar.date(byAdding: .day, value: $0, to: Date()) }
    }

    func select(date: Date) {
        selectedDate = calendar.startOfDay(for: date)
        ensurePlanExists(for: selectedDate)
    }

    func addItem(_ title: String, to section: PlannerSection) {
        var plan = selectedPlan
        plan.itemsBySection[section, default: []].append(ChecklistItem(title: title))
        selectedPlan = plan
    }

    func toggleItem(section: PlannerSection, itemID: UUID) {
        var plan = selectedPlan
        guard let idx = plan.itemsBySection[section]?.firstIndex(where: { $0.id == itemID }) else { return }
        plan.itemsBySection[section]?[idx].isDone.toggle()
        selectedPlan = plan
    }

    func toggleRollover(section: PlannerSection, itemID: UUID) {
        var plan = selectedPlan
        guard let idx = plan.itemsBySection[section]?.firstIndex(where: { $0.id == itemID }) else { return }
        plan.itemsBySection[section]?[idx].rolloverToNextDay.toggle()
        selectedPlan = plan
    }

    func rolloverUncheckedTasksToNextDay() {
        let today = selectedDate
        guard let nextDay = calendar.date(byAdding: .day, value: 1, to: today) else { return }

        ensurePlanExists(for: nextDay)

        var source = selectedPlan
        var destination = plan(for: nextDay)

        for section in PlannerSection.allCases {
            let rolloverItems = source.itemsBySection[section, default: []]
                .filter { !$0.isDone && $0.rolloverToNextDay }
                .map { ChecklistItem(title: $0.title, isDone: false, rolloverToNextDay: true) }

            destination.itemsBySection[section, default: []].append(contentsOf: rolloverItems)
        }

        plans[key(for: today)] = source
        plans[key(for: nextDay)] = destination
        persist()
    }

    func updateSelectedPlan(_ transform: (inout DailyPlan) -> Void) {
        var plan = selectedPlan
        transform(&plan)
        selectedPlan = plan
    }

    func plan(for date: Date) -> DailyPlan {
        plans[key(for: date)] ?? .empty(for: calendar.startOfDay(for: date))
    }

    private func ensurePlanExists(for date: Date) {
        let normalized = calendar.startOfDay(for: date)
        let dateKey = key(for: normalized)

        if plans[dateKey] == nil {
            plans[dateKey] = .empty(for: normalized)
            persist()
        }
    }

    private func key(for date: Date) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withFullDate]
        return formatter.string(from: calendar.startOfDay(for: date))
    }

    private func persist() {
        if let data = try? encoder.encode(plans) {
            UserDefaults.standard.set(data, forKey: persistenceKey)
        }
    }
}
