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

    func progressSummary(goals: DailyGoals) -> String {
        let stepsPct = goals.steps > 0 ? min(stepsToday * 100 / goals.steps, 100) : 0
        let exercisePct = goals.exerciseMinutes > 0 ? min(exerciseMinutesToday * 100 / goals.exerciseMinutes, 100) : 0
        let standPct = goals.standMinutes > 0 ? min(standMinutesToday * 100 / goals.standMinutes, 100) : 0
        let avg = (stepsPct + exercisePct + standPct) / 3
        return "\(avg)% completado"
    }
}
