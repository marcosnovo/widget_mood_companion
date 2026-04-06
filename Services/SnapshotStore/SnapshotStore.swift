import Foundation

protocol SnapshotStoring {
    func save(snapshot: AvatarSnapshot)
    func loadSnapshot() -> AvatarSnapshot?
    func save(goals: DailyGoals)
    func loadGoals() -> DailyGoals
    func saveBuilderState(_ state: AvatarBuilderState)
    func loadBuilderState() -> AvatarBuilderState?
}

struct SnapshotStore: SnapshotStoring {
    private let defaults: UserDefaults?
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(suiteName: String = AppGroup.id) {
        self.defaults = UserDefaults(suiteName: suiteName)
    }

    func save(snapshot: AvatarSnapshot) {
        guard let defaults, let data = try? encoder.encode(snapshot) else { return }
        defaults.set(data, forKey: AppGroup.snapshotKey)
    }

    func loadSnapshot() -> AvatarSnapshot? {
        guard let defaults, let data = defaults.data(forKey: AppGroup.snapshotKey) else { return nil }
        return try? decoder.decode(AvatarSnapshot.self, from: data)
    }

    func save(goals: DailyGoals) {
        guard let defaults, let data = try? encoder.encode(goals) else { return }
        defaults.set(data, forKey: AppGroup.goalsKey)
    }

    func loadGoals() -> DailyGoals {
        guard let defaults, let data = defaults.data(forKey: AppGroup.goalsKey) else { return .default }
        return (try? decoder.decode(DailyGoals.self, from: data)) ?? .default
    }

    func saveBuilderState(_ state: AvatarBuilderState) {
        guard let defaults, let data = try? encoder.encode(state) else { return }
        defaults.set(data, forKey: AppGroup.builderStateKey)
    }

    func loadBuilderState() -> AvatarBuilderState? {
        guard let defaults, let data = defaults.data(forKey: AppGroup.builderStateKey) else { return nil }
        return try? decoder.decode(AvatarBuilderState.self, from: data)
    }
}
