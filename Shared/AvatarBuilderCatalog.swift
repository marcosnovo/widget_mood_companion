import SwiftUI

struct BodyOption: Identifiable, Equatable {
    let id: String
    let label: String

    var name: String { label }
}

struct BodyColorOption: Identifiable, Equatable {
    let id: String
    let label: String
    let body: Color
    let accent: Color
    let highlight: Color
    let outline: Color

    var name: String { label }
    var bodyColor: Color { body }
    var bodyAccentColor: Color { accent }
    var bodyHighlightColor: Color { highlight }
    var outlineColor: Color { outline }
    var swatch: Color { body }
}

struct EyesOption: Identifiable, Equatable {
    let id: String
    let label: String
    let svg: String?

    var name: String { label }
}

typealias AvatarBodyOption = BodyOption
typealias AvatarBodyColorOption = BodyColorOption
typealias AvatarEyesOption = EyesOption

enum AvatarBuilderCatalog {
    static let defaultBodyId = "body_01"
    static let defaultColorId = "yellow_01"
    static let defaultEyesId = "eyes_none"

    static let bodies: [BodyOption] = [
        BodyOption(id: "body_01", label: "Sprout"),
        BodyOption(id: "body_02", label: "Body 02"),
        BodyOption(id: "body_03", label: "Body 03"),
        BodyOption(id: "body_04", label: "Body 04")
    ]

    static func body(by id: String) -> BodyOption {
        bodies.first(where: { $0.id == id }) ?? bodies[0]
    }

    static let colors: [BodyColorOption] = [
        BodyColorOption(id: "yellow_01", label: "Amarillo", body: Color(hex: "FFC312"), accent: Color(hex: "F79F1F"), highlight: Color(hex: "FFE082"), outline: Color(hex: "1B1464")),
        BodyColorOption(id: "green_01", label: "Verde", body: Color(hex: "A3CB38"), accent: Color(hex: "009432"), highlight: Color(hex: "C8E6C9"), outline: Color(hex: "1B1464")),
        BodyColorOption(id: "blue_01", label: "Azul", body: Color(hex: "0652DD"), accent: Color(hex: "1289A7"), highlight: Color(hex: "BBDEFB"), outline: Color(hex: "0C2461")),
        BodyColorOption(id: "pink_01", label: "Rosa", body: Color(hex: "FDA7DF"), accent: Color(hex: "D980FA"), highlight: Color(hex: "F8BBD0"), outline: Color(hex: "6F1E51")),
        BodyColorOption(id: "orange_01", label: "Naranja", body: Color(hex: "F79F1F"), accent: Color(hex: "E55039"), highlight: Color(hex: "FFCCBC"), outline: Color(hex: "1B1464")),
        BodyColorOption(id: "purple_01", label: "Morado", body: Color(hex: "8854D0"), accent: Color(hex: "6C5CE7"), highlight: Color(hex: "D1C4E9"), outline: Color(hex: "1B1464")),
        BodyColorOption(id: "red_01", label: "Rojo", body: Color(hex: "EB3B5A"), accent: Color(hex: "B71540"), highlight: Color(hex: "FFCDD2"), outline: Color(hex: "1B1464")),
        BodyColorOption(id: "mint_01", label: "Menta", body: Color(hex: "00B894"), accent: Color(hex: "00CEC9"), highlight: Color(hex: "B2DFDB"), outline: Color(hex: "0C2461")),
        BodyColorOption(id: "coral_01", label: "Coral", body: Color(hex: "FC5C65"), accent: Color(hex: "EB3B5A"), highlight: Color(hex: "FFAB91"), outline: Color(hex: "1B1464")),
        BodyColorOption(id: "teal_01", label: "Teal", body: Color(hex: "22A6B3"), accent: Color(hex: "7ED6DF"), highlight: Color(hex: "B2EBF2"), outline: Color(hex: "0C2461"))
    ]

    static let bodyColors = colors

    static func bodyColor(by id: String) -> BodyColorOption {
        colors.first(where: { $0.id == id }) ?? colors[0]
    }

    static let eyeVariants: [EyesOption] = [
        EyesOption(id: "eyes_none", label: "Sin ojos", svg: nil),
        EyesOption(id: "eyes_variant_01", label: "Clásicos", svg: "eyes_01"),
        EyesOption(id: "eyes_variant_02", label: "Ojos 02", svg: "eyes_02")
    ]

    static func eyes(by id: String) -> EyesOption {
        eyeVariants.first(where: { $0.id == id }) ?? eyeVariants[0]
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r, g, b: Double
        switch hex.count {
        case 6:
            r = Double((int >> 16) & 0xFF) / 255
            g = Double((int >> 8) & 0xFF) / 255
            b = Double(int & 0xFF) / 255
        default:
            r = 1
            g = 1
            b = 1
        }

        self.init(red: r, green: g, blue: b)
    }
}
