//
//  WidgetMocks.swift
//  AvatarWidget
//
//  Created by Marcos on 07/04/2026.
//


import Foundation

enum WidgetMocks {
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
}
