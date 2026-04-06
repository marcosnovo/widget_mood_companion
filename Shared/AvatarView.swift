import SwiftUI

struct AvatarView: View {
    let status: AvatarStatus
    let expression: AvatarExpression
    let pose: AvatarPose
    let style: AvatarStyle
    let accessory: AvatarAccessory
    let character: AvatarCharacter
    var size: CGFloat = 170

    init(
        status: AvatarStatus,
        expression: AvatarExpression,
        pose: AvatarPose,
        style: AvatarStyle,
        accessory: AvatarAccessory,
        character: AvatarCharacter = .sprout,
        size: CGFloat = 170
    ) {
        self.status = status
        self.expression = expression
        self.pose = pose
        self.style = style
        self.accessory = accessory
        self.character = character
        self.size = size
    }

    private var lean: Double {
        switch pose {
        case .curled: return -8
        case .slouch: return 8
        case .walk: return -10
        case .stretch: return -3
        case .celebrate: return -4
        case .neutral: return 0
        }
    }

    private var headOffset: CGFloat {
        switch status {
        case .tired: return 6
        case .sleeping: return 10
        case .walking: return -2
        case .active, .almostGoal, .goalCompleted, .greatDay: return -4
        default: return 0
        }
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(status.accentColor.opacity(0.2))
                .frame(width: size)

            bodyPart
            tailPart
            headPart
            earPart
            handPart
            accessoryPart
            sparklePart
            shadowPart
        }
        .rotationEffect(.degrees(lean))
        .animation(.spring(response: 0.45, dampingFraction: 0.72), value: status)
        .accessibilityLabel("Mascota \(character.displayName), estado \(status.shortText)")
    }

    private var baseGradient: LinearGradient {
        LinearGradient(
            colors: [style.bodyColor, style.bodyColor.opacity(0.72)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private var bodyPart: some View {
        RoundedRectangle(cornerRadius: size * 0.18, style: .continuous)
            .fill(baseGradient)
            .frame(width: size * 0.34, height: size * 0.28)
            .offset(y: size * 0.20)
            .overlay(alignment: .center) {
                Circle()
                    .fill(Color.white.opacity(0.35))
                    .frame(width: size * 0.12)
                    .offset(y: size * 0.04)
            }
    }

    private var headPart: some View {
        Circle()
            .fill(baseGradient)
            .frame(width: size * 0.56)
            .overlay(facePart)
            .offset(y: -size * 0.02 + headOffset)
    }

    private var facePart: some View {
        VStack(spacing: size * 0.035) {
            HStack(spacing: size * 0.13) {
                eyeView
                eyeView
            }
            mouthView
        }
        .offset(y: size * 0.06)
    }

    private var eyeView: some View {
        Group {
            if status == .sleeping {
                Capsule().frame(width: size * 0.07, height: size * 0.014)
            } else {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .frame(width: size * 0.07, height: eyeHeight)
                    .overlay(alignment: .topTrailing) {
                        Circle().fill(Color.white.opacity(0.9)).frame(width: size * 0.018)
                    }
            }
        }
        .foregroundStyle(AppColors.ink)
    }

    private var eyeHeight: CGFloat {
        switch status {
        case .noData: return size * 0.03
        case .tired: return size * 0.022
        case .active, .almostGoal, .goalCompleted, .greatDay: return size * 0.052
        default: return size * 0.043
        }
    }

    @ViewBuilder
    private var mouthView: some View {
        switch status {
        case .noData:
            Capsule().fill(AppColors.ink.opacity(0.8)).frame(width: size * 0.08, height: size * 0.012)
        case .sleeping:
            Text("zZ")
                .font(.system(size: size * 0.07, weight: .bold, design: .rounded))
                .foregroundStyle(AppColors.secondaryInk)
        case .tired:
            Circle().stroke(AppColors.ink, lineWidth: 2).frame(width: size * 0.06, height: size * 0.045)
        case .walking, .almostGoal:
            Capsule().fill(AppColors.ink).frame(width: size * 0.09, height: size * 0.014)
        case .active, .goalCompleted:
            Circle().trim(from: 0.1, to: 0.6).stroke(AppColors.ink, lineWidth: 2.3).frame(width: size * 0.11, height: size * 0.08)
        case .greatDay:
            Circle().trim(from: 0.08, to: 0.68).stroke(AppColors.ink, lineWidth: 2.8).frame(width: size * 0.14, height: size * 0.1)
        case .idle:
            Capsule().fill(AppColors.ink).frame(width: size * 0.08, height: size * 0.012)
        }
    }

    private var handPart: some View {
        HStack(spacing: size * 0.30) {
            Capsule().fill(style.bodyColor).frame(width: size * 0.08, height: size * 0.16)
            Capsule().fill(style.bodyColor).frame(width: size * 0.08, height: size * 0.16)
        }
        .offset(y: size * 0.15)
    }

    private var earPart: some View {
        Group {
            switch character {
            case .sprout:
                HStack(spacing: size * 0.16) {
                    Ellipse().fill(style.bodyColor).frame(width: size * 0.10, height: size * 0.16)
                    Ellipse().fill(style.bodyColor).frame(width: size * 0.10, height: size * 0.16)
                }
                .offset(y: -size * 0.28)
            case .cub:
                HStack(spacing: size * 0.22) {
                    Circle().fill(style.bodyColor).frame(width: size * 0.12)
                    Circle().fill(style.bodyColor).frame(width: size * 0.12)
                }
                .offset(y: -size * 0.24)
            case .dino:
                HStack(spacing: size * 0.08) {
                    ForEach(0..<3) { _ in
                        Capsule().fill(style.bodyColor).frame(width: size * 0.06, height: size * 0.12)
                    }
                }
                .offset(y: -size * 0.30)
            }
        }
    }

    private var tailPart: some View {
        Group {
            switch character {
            case .sprout:
                EmptyView()
            case .cub:
                Circle().fill(style.bodyColor.opacity(0.95)).frame(width: size * 0.12).offset(x: size * 0.24, y: size * 0.18)
            case .dino:
                Capsule().fill(style.bodyColor.opacity(0.95)).frame(width: size * 0.18, height: size * 0.08).offset(x: size * 0.26, y: size * 0.22)
            }
        }
    }

    @ViewBuilder
    private var accessoryPart: some View {
        switch accessory {
        case .none:
            EmptyView()
        case .cap:
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(AppColors.lavender)
                .frame(width: size * 0.28, height: size * 0.09)
                .overlay(alignment: .bottom) {
                    Capsule().fill(AppColors.lavender.opacity(0.95)).frame(width: size * 0.20, height: size * 0.03).offset(y: size * 0.03)
                }
                .offset(y: -size * 0.24)
        case .leaf:
            Image(systemName: "leaf.fill")
                .font(.system(size: size * 0.13, weight: .bold))
                .foregroundStyle(AppColors.mint)
                .offset(y: -size * 0.25)
        }
    }

    @ViewBuilder
    private var sparklePart: some View {
        if status == .greatDay || status == .goalCompleted {
            HStack(spacing: size * 0.27) {
                Image(systemName: "sparkles")
                Image(systemName: "star.fill")
            }
            .font(.system(size: size * 0.07, weight: .bold))
            .foregroundStyle(AppColors.yellow)
            .offset(y: -size * 0.36)
        }
    }

    private var shadowPart: some View {
        Ellipse()
            .fill(Color.black.opacity(0.10))
            .frame(width: size * 0.35, height: size * 0.06)
            .offset(y: size * 0.38)
    }
}

#Preview {
    AvatarView(status: .greatDay, expression: .excited, pose: .celebrate, style: .mint, accessory: .cap, character: .cub)
        .padding()
}

extension AvatarStatus {
    var accentColor: Color {
        switch self {
        case .noData, .sleeping:
            return AppColors.lavender
        case .tired:
            return AppColors.peach
        case .idle, .active:
            return AppColors.mint
        case .walking:
            return AppColors.aqua
        case .almostGoal:
            return AppColors.yellow
        case .goalCompleted:
            return AppColors.peach
        case .greatDay:
            return AppColors.coral
        }
    }

    var supportiveText: String {
        switch self {
        case .noData:
            return "Activa permisos para empezar"
        case .sleeping:
            return "Recuperando energía"
        case .tired:
            return "Un paseo suave puede ayudar"
        case .idle:
            return "Día estable y tranquilo"
        case .walking:
            return "Sigue así, buen movimiento"
        case .active:
            return "Ritmo saludable"
        case .almostGoal:
            return "Te falta muy poco"
        case .goalCompleted:
            return "Objetivos del día logrados"
        case .greatDay:
            return "Hoy brillaste"
        }
    }
}
