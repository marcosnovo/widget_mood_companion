import Foundation

struct AvatarSnapshot: Codable, Equatable {
    let status: AvatarStatus
    let expression: AvatarExpression
    let pose: AvatarPose
    let style: AvatarStyle
    let accessory: AvatarAccessory
    let character: AvatarCharacter
    let health: HealthSummary
    let goals: DailyGoals
    let lastUpdated: Date

    init(
        status: AvatarStatus = .idle,
        expression: AvatarExpression = .happy,
        pose: AvatarPose = .neutral,
        style: AvatarStyle = .mint,
        accessory: AvatarAccessory = .none,
        character: AvatarCharacter = AvatarCharacter(bodyId: "body_01", bodyColorId: "mint_01", eyesId: "eyes_variant_01"),
        health: HealthSummary = .empty,
        goals: DailyGoals = .default,
        lastUpdated: Date = .now
    ) {
        self.status = status
        self.expression = expression
        self.pose = pose
        self.style = style
        self.accessory = accessory
        self.character = character
        self.health = health
        self.goals = goals
        self.lastUpdated = lastUpdated
    }

    static let empty = AvatarSnapshot()
}
