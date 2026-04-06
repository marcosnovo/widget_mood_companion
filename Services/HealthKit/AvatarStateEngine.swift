import Foundation

struct AvatarStateEngine {
    func evaluate(summary: HealthSummary, goals: DailyGoals, previous: AvatarStatus?) -> AvatarStatus {
        if summary.stepsToday == 0,
           summary.exerciseMinutesToday == 0,
           summary.standMinutesToday == 0,
           summary.sleepMinutesLastNight == 0 {
            return .noData
        }

        if summary.stepsToday == 0 && summary.exerciseMinutesToday == 0 && summary.standMinutesToday == 0 {
            return .sleeping
        }

        let scores = progress(summary: summary, goals: goals)
        let average = (scores.steps + scores.exercise + scores.stand + scores.sleep) / 4

        let candidate: AvatarStatus
        if average >= 1.10 && scores.sleep >= 1.0 {
            candidate = .greatDay
        } else if average >= 1.0 {
            candidate = .goalCompleted
        } else if average >= 0.9 {
            candidate = .almostGoal
        } else if scores.steps >= 0.65 || scores.exercise >= 0.65 {
            candidate = .active
        } else if scores.steps >= 0.40 {
            candidate = .walking
        } else if scores.sleep < 0.7 {
            candidate = .tired
        } else {
            candidate = .idle
        }

        return applyHysteresis(previous: previous, candidate: candidate, average: average)
    }

    private func progress(summary: HealthSummary, goals: DailyGoals) -> (steps: Double, exercise: Double, stand: Double, sleep: Double) {
        (
            steps: safeDivision(summary.stepsToday, goals.steps),
            exercise: safeDivision(summary.exerciseMinutesToday, goals.exerciseMinutes),
            stand: safeDivision(summary.standMinutesToday, goals.standMinutes),
            sleep: safeDivision(summary.sleepMinutesLastNight, goals.sleepMinutes)
        )
    }

    private func safeDivision(_ value: Int, _ goal: Int) -> Double {
        guard goal > 0 else { return 0 }
        return Double(value) / Double(goal)
    }

    private func applyHysteresis(previous: AvatarStatus?, candidate: AvatarStatus, average: Double) -> AvatarStatus {
        guard let previous else { return candidate }
        if previous == .goalCompleted && average > 0.85 && candidate != .greatDay {
            return .goalCompleted
        }
        if previous == .almostGoal && average > 0.82 && candidate == .active {
            return .almostGoal
        }
        if previous == .active && average > 0.55 && candidate == .walking {
            return .active
        }
        return candidate
    }
}
