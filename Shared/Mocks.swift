import Foundation

enum Mocks {
    static let healthySummary = HealthSummary(
        stepsToday: 9200,
        exerciseMinutesToday: 34,
        standMinutesToday: 410,
        sleepMinutesLastNight: 440
    )

    static let greatSnapshot = AvatarSnapshot(
        status: .greatDay,
        expression: .excited,
        pose: .celebrate,
        style: .mint,
        accessory: .leaf,
        character: .sprout,
        health: healthySummary,
        goals: .default,
        lastUpdated: .now
    )

    static let defaultBuilderState = AvatarBuilderState(
        selectedBodyId: AvatarBuilderCatalog.defaultBodyId,
        selectedBodyColorId: AvatarBuilderCatalog.defaultBodyColorId,
        selectedEyesId: AvatarBuilderCatalog.defaultEyesId
    )
}
