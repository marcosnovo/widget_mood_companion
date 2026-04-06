import SwiftUI

struct AvatarBodyOption: Identifiable, Hashable {
    let id: String
    let name: String
    let svg: String
}

struct AvatarBodyColorOption: Identifiable, Hashable {
    let id: String
    let name: String
    let bodyColor: Color
    let bodyAccentColor: Color
    let bodyHighlightColor: Color
}

struct AvatarEyesOption: Identifiable, Hashable {
    let id: String
    let name: String
    let svg: String?
}

enum AvatarBuilderCatalog {
    static let defaultBodyId = "body_variant_01"
    static let defaultBodyColorId = "mint_01"
    static let defaultEyesId = "eyes_variant_01"

    static let bodies: [AvatarBodyOption] = [
        .init(id: "body_variant_01", name: "Body 01", svg: AvatarSVGAssets.bodyVariant01)
    ]

    static let bodyColors: [AvatarBodyColorOption] = [
        .init(id: "mint_01", name: "Menta", bodyColor: Color(hex: "85D7AB"), bodyAccentColor: Color(hex: "62C08D"), bodyHighlightColor: Color(hex: "C8EFD6")),
        .init(id: "green_01", name: "Verde suave", bodyColor: Color(hex: "8ED6A0"), bodyAccentColor: Color(hex: "6CBD83"), bodyHighlightColor: Color(hex: "D5F1DB")),
        .init(id: "yellow_01", name: "Amarillo", bodyColor: Color(hex: "F4DD8A"), bodyAccentColor: Color(hex: "D6BE67"), bodyHighlightColor: Color(hex: "F9EFC1")),
        .init(id: "peach_01", name: "Melocotón", bodyColor: Color(hex: "F4B79D"), bodyAccentColor: Color(hex: "DE997E"), bodyHighlightColor: Color(hex: "FBE0D2")),
        .init(id: "pink_01", name: "Rosa pastel", bodyColor: Color(hex: "F2AFC7"), bodyAccentColor: Color(hex: "D989A8"), bodyHighlightColor: Color(hex: "F9DBE8")),
        .init(id: "lilac_01", name: "Lila", bodyColor: Color(hex: "BEAFE9"), bodyAccentColor: Color(hex: "A08AD3"), bodyHighlightColor: Color(hex: "E6DFF8")),
        .init(id: "sky_01", name: "Azul cielo", bodyColor: Color(hex: "9CCDF3"), bodyAccentColor: Color(hex: "79AFDA"), bodyHighlightColor: Color(hex: "D8ECFB")),
        .init(id: "turquoise_01", name: "Turquesa", bodyColor: Color(hex: "89D8D3"), bodyAccentColor: Color(hex: "63BAB4"), bodyHighlightColor: Color(hex: "D0F2EF")),
        .init(id: "cream_01", name: "Crema", bodyColor: Color(hex: "F2DFC0"), bodyAccentColor: Color(hex: "D9C39F"), bodyHighlightColor: Color(hex: "FAF0DD")),
        .init(id: "coral_01", name: "Coral", bodyColor: Color(hex: "EEA59D"), bodyAccentColor: Color(hex: "D68078"), bodyHighlightColor: Color(hex: "F9D7D2"))
    ]

    static let eyes: [AvatarEyesOption] = [
        .init(id: "none", name: "Sin ojos", svg: nil),
        .init(id: "eyes_variant_01", name: "Ojos 01", svg: AvatarSVGAssets.eyesVariant01)
    ]

    static func body(by id: String) -> AvatarBodyOption {
        bodies.first(where: { $0.id == id }) ?? bodies[0]
    }

    static func bodyColor(by id: String) -> AvatarBodyColorOption {
        bodyColors.first(where: { $0.id == id }) ?? bodyColors[0]
    }

    static func eyes(by id: String) -> AvatarEyesOption {
        eyes.first(where: { $0.id == id }) ?? eyes[1]
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255.0
        let g = Double((int >> 8) & 0xFF) / 255.0
        let b = Double(int & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
