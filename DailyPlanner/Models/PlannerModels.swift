import Foundation

enum PlannerSection: String, CaseIterable, Identifiable, Codable {
    case topPriorities = "Top Priorities"
    case callsEmails = "Calls & Emails"
    case personalTodo = "Personal To-Do"
    case todoList = "Daily To-Do List"
    case schedules = "Daily Schedules"
    case appointments = "Appointments"

    var id: String { rawValue }

    var systemImage: String {
        switch self {
        case .topPriorities: return "exclamationmark.circle"
        case .callsEmails: return "phone"
        case .personalTodo: return "person"
        case .todoList: return "checklist"
        case .schedules: return "calendar"
        case .appointments: return "clock"
        }
    }
}

struct ChecklistItem: Identifiable, Codable {
    var id: UUID = UUID()
    var title: String
    var isDone: Bool = false
    var rolloverToNextDay: Bool = false
}

struct WaterEntry: Identifiable, Codable {
    var id: UUID = UUID()
    var amountML: Int
    var loggedAt: Date = Date()
}

struct DayRating: Codable {
    var productivity: Int = 3 // 1...5
    var mood: Int = 3 // 1...5
    var health: Int = 3 // 1...5
}

struct DailyPlan: Codable {
    var date: Date
    var itemsBySection: [PlannerSection: [ChecklistItem]]
    var notes: String = ""
    var notesForTomorrow: String = ""
    var breakfast: String = ""
    var lunch: String = ""
    var dinner: String = ""
    var waterEntries: [WaterEntry] = []
    var exerciseMinutes: Int = 0
    var expense: Double = 0
    var depositedForFuture: Double = 0
    var rating: DayRating = DayRating()

    static func empty(for date: Date) -> DailyPlan {
        .init(
            date: date,
            itemsBySection: Dictionary(uniqueKeysWithValues: PlannerSection.allCases.map { ($0, []) })
        )
    }

    var totalWaterML: Int {
        waterEntries.reduce(0) { $0 + $1.amountML }
    }
}
