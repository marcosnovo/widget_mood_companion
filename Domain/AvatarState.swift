import Foundation
import SwiftUI

enum AvatarPose: String, Codable, CaseIterable {
    case curled
    case slouch
    case neutral
    case stretch
    case walk
    case celebrate
}

enum AvatarExpression: String, Codable, CaseIterable {
    case asleep
    case tired
    case calm
    case focused
    case happy
    case excited
}

enum AvatarStatus: String, Codable, CaseIterable {
    case noData
    case sleeping
    case tired
    case idle
    case walking
    case active
    case almostGoal
    case goalCompleted
    case greatDay

    var shortText: String {
        switch self {
        case .noData: return "Sin datos"
        case .sleeping: return "Descansando"
        case .tired: return "Necesita energía"
        case .idle: return "Modo tranquilo"
        case .walking: return "En movimiento"
        case .active: return "Buen ritmo"
        case .almostGoal: return "Casi lo logras"
        case .goalCompleted: return "Objetivo cumplido"
        case .greatDay: return "Día excelente"
        }
    }

    var mappedPose: AvatarPose {
        switch self {
        case .noData: return .neutral
        case .sleeping: return .curled
        case .tired: return .slouch
        case .idle: return .neutral
        case .walking: return .walk
        case .active: return .stretch
        case .almostGoal: return .stretch
        case .goalCompleted: return .celebrate
        case .greatDay: return .celebrate
        }
    }

    var mappedExpression: AvatarExpression {
        switch self {
        case .noData: return .calm
        case .sleeping: return .asleep
        case .tired: return .tired
        case .idle: return .calm
        case .walking: return .focused
        case .active: return .happy
        case .almostGoal: return .focused
        case .goalCompleted: return .happy
        case .greatDay: return .excited
        }
    }

    var accentColor: Color {
        switch self {
        case .noData:        return Color.gray
        case .sleeping:      return Color(red: 0.68, green: 0.62, blue: 0.93)
        case .tired:         return Color(red: 0.97, green: 0.62, blue: 0.41)
        case .idle:          return Color(red: 0.42, green: 0.70, blue: 0.95)
        case .walking:       return Color(red: 0.46, green: 0.82, blue: 0.72)
        case .active:        return Color(red: 0.46, green: 0.82, blue: 0.72)
        case .almostGoal:    return Color(red: 0.97, green: 0.62, blue: 0.41)
        case .goalCompleted: return Color(red: 0.46, green: 0.82, blue: 0.72)
        case .greatDay:      return Color(red: 0.68, green: 0.62, blue: 0.93)
        }
    }

    var supportiveText: String {
        switch self {
        case .noData:        return "Abre la app para empezar"
        case .sleeping:      return "Descansa bien 💤"
        case .tired:         return "Un paseo te vendrá genial"
        case .idle:          return "¿Listo para moverse?"
        case .walking:       return "¡Sigue así!"
        case .active:        return "¡Gran ritmo! 💪"
        case .almostGoal:    return "¡Ya casi lo tienes!"
        case .goalCompleted: return "¡Objetivo cumplido! 🎉"
        case .greatDay:      return "¡Día increíble! ⭐"
        }
    }
}
