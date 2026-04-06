import Foundation

struct DailyGoals: Codable, Equatable {
    let steps: Int
    let exerciseMinutes: Int
    let standMinutes: Int
    let sleepMinutes: Int
}

extension DailyGoals {
    static let `default` = DailyGoals(
        steps: 8000,
        exerciseMinutes: 30,
        standMinutes: 60,
        sleepMinutes: 480
    )
}
