import Foundation

struct AvatarBuilderState: Codable, Equatable {
    var selectedBodyId: String
    var selectedBodyColorId: String
    var selectedEyesId: String

    static let `default` = AvatarBuilderState(
        selectedBodyId: AvatarBuilderCatalog.defaultBodyId,
        selectedBodyColorId: AvatarBuilderCatalog.defaultColorId,
        selectedEyesId: AvatarBuilderCatalog.defaultEyesId
    )

    // MARK: - Persistence (uses AppGroup for shared access with Widget)

    func save() {
        guard let data = try? JSONEncoder().encode(self),
              let store = UserDefaults(suiteName: AppGroup.id) else { return }
        store.set(data, forKey: AppGroup.builderStateKey)
    }

    static func load() -> AvatarBuilderState? {
        guard let store = UserDefaults(suiteName: AppGroup.id),
              let data = store.data(forKey: AppGroup.builderStateKey),
              let state = try? JSONDecoder().decode(AvatarBuilderState.self, from: data) else { return nil }
        return state
    }
}
