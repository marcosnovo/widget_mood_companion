import Foundation

// MARK: - Mocks

enum Mocks {
    static let healthySummary = HealthSummary(
        stepsToday: 7200,
        exerciseMinutesToday: 35,
        standMinutesToday: 10,
        sleepMinutesLastNight: 420
    )

    static let greatSnapshot = AvatarSnapshot(
        status: .active,
        expression: .happy,
        pose: .neutral,
        style: AvatarStyle.default,
        accessory: .none,
        character: AvatarCharacter(
            bodyId: "body_01",
            bodyColorId: "mint_01",
            eyesId: "eyes_variant_01"
        ),
        health: healthySummary,
        goals: .default,
        lastUpdated: Date()
    )

    static let defaultBuilderState = AvatarBuilderState.default
}

// MARK: - Preview Services

final class PreviewHealthKitManager: HealthKitManaging {
    func requestAuthorization() async throws {}
    func fetchTodaySummary() async throws -> HealthSummary { Mocks.healthySummary }
}

struct PreviewSnapshotStore: SnapshotStoring {
    func save(snapshot: AvatarSnapshot) {}
    func loadSnapshot() -> AvatarSnapshot? { Mocks.greatSnapshot }
    func save(goals: DailyGoals) {}
    func loadGoals() -> DailyGoals { .default }
    func saveBuilderState(_ state: AvatarBuilderState) {}
    func loadBuilderState() -> AvatarBuilderState? { Mocks.defaultBuilderState }
}
