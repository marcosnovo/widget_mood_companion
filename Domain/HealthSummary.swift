import Foundation

struct HealthSummary: Codable, Equatable {
    let stepsToday: Int
    let exerciseMinutesToday: Int
    let standMinutesToday: Int
    let sleepMinutesLastNight: Int
}

extension HealthSummary {
    static let empty = HealthSummary(
        stepsToday: 0,
        exerciseMinutesToday: 0,
        standMinutesToday: 0,
        sleepMinutesLastNight: 0
    )
}
