import Foundation
import SwiftUI
import WidgetKit

@MainActor
final class HomeViewModel: ObservableObject {
    @Published var snapshot: AvatarSnapshot
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var builderState: AvatarBuilderState?

    private let healthKitManager: HealthKitManaging
    private let snapshotStore: SnapshotStoring
    private let stateEngine = AvatarStateEngine()

    init(
        healthKitManager: HealthKitManaging = HealthKitManager(),
        snapshotStore: SnapshotStoring = SnapshotStore()
    ) {
        self.healthKitManager = healthKitManager
        self.snapshotStore = snapshotStore
        self.snapshot = snapshotStore.loadSnapshot() ?? Mocks.greatSnapshot
        self.builderState = snapshotStore.loadBuilderState()
    }

    var avatarStyle: AvatarStyle { snapshot.style }
    var avatarAccessory: AvatarAccessory { snapshot.accessory }
    var avatarCharacter: AvatarCharacter { snapshot.character }

    func requestPermissions() async {
        do {
            try await healthKitManager.requestAuthorization()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func refresh() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let goals = snapshotStore.loadGoals()
            let summary = try await healthKitManager.fetchTodaySummary()
            let status = stateEngine.evaluate(summary: summary, goals: goals, previous: snapshot.status)

            let newSnapshot = AvatarSnapshot(
                status: status,
                expression: status.mappedExpression,
                pose: status.mappedPose,
                style: snapshot.style,
                accessory: snapshot.accessory,
                character: snapshot.character,
                health: summary,
                goals: goals,
                lastUpdated: .now
            )
            snapshot = newSnapshot
            snapshotStore.save(snapshot: newSnapshot)
            WidgetCenter.shared.reloadAllTimelines()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func updateStyle(_ style: AvatarStyle) {
        snapshot = AvatarSnapshot(
            status: snapshot.status, expression: snapshot.expression, pose: snapshot.pose,
            style: style, accessory: snapshot.accessory, character: snapshot.character,
            health: snapshot.health, goals: snapshot.goals, lastUpdated: .now
        )
        snapshotStore.save(snapshot: snapshot)
    }

    func updateAccessory(_ accessory: AvatarAccessory) {
        snapshot = AvatarSnapshot(
            status: snapshot.status, expression: snapshot.expression, pose: snapshot.pose,
            style: snapshot.style, accessory: accessory, character: snapshot.character,
            health: snapshot.health, goals: snapshot.goals, lastUpdated: .now
        )
        snapshotStore.save(snapshot: snapshot)
    }

    func updateBuilderState(_ state: AvatarBuilderState) {
        builderState = state
        snapshotStore.saveBuilderState(state)
        WidgetCenter.shared.reloadAllTimelines()
    }

    func saveGoals(_ goals: DailyGoals) {
        snapshotStore.save(goals: goals)
        snapshot = AvatarSnapshot(
            status: snapshot.status, expression: snapshot.expression, pose: snapshot.pose,
            style: snapshot.style, accessory: snapshot.accessory, character: snapshot.character,
            health: snapshot.health, goals: goals, lastUpdated: .now
        )
        snapshotStore.save(snapshot: snapshot)
    }
}
