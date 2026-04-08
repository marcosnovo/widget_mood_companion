import Foundation

struct AvatarCharacter: Codable, Equatable {
    let bodyId: String
    let bodyColorId: String
    let eyesId: String
    var name: String

    init(bodyId: String, bodyColorId: String, eyesId: String, name: String = "Mi Avatar") {
        self.bodyId = bodyId
        self.bodyColorId = bodyColorId
        self.eyesId = eyesId
        self.name = name
    }

    init(from state: AvatarBuilderState) {
        self.bodyId = state.selectedBodyId
        self.bodyColorId = state.selectedBodyColorId
        self.eyesId = state.selectedEyesId
        self.name = "Mi Avatar"
    }
}
