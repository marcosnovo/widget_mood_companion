import SwiftUI

enum AvatarStyle: String, Codable, CaseIterable, Identifiable {
    case mint
    case lavender
    case sunset
    case sky

    var id: String { rawValue }

    var bodyColor: Color {
        switch self {
        case .mint: return Color(red: 0.46, green: 0.82, blue: 0.72)
        case .lavender: return Color(red: 0.68, green: 0.62, blue: 0.93)
        case .sunset: return Color(red: 0.97, green: 0.62, blue: 0.41)
        case .sky: return Color(red: 0.42, green: 0.70, blue: 0.95)
        }
    }
}

enum AvatarAccessory: String, Codable, CaseIterable, Identifiable {
    case none
    case cap
    case leaf

    var id: String { rawValue }
}

enum AvatarCharacter: String, Codable, CaseIterable, Identifiable {
    case sprout
    case cub
    case dino

    var id: String { rawValue }
}
