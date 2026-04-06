import Foundation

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
