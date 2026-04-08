import SwiftUI

// MARK: - Composite View (used in Home, Widget, etc.)

struct AvatarCompositeView: View {
    let state: AvatarBuilderState

    var body: some View {
        GeometryReader { geo in
            let size = min(geo.size.width, geo.size.height)

            ZStack {
                AvatarBodyRenderer(colors: colorOption, bodyId: state.selectedBodyId)
                    .frame(width: size * 0.88, height: size * 0.96)

                if eyesOption.svg != nil {
                    AvatarEyesRenderer(eyes: eyesOption)
                        .frame(width: size * eyesWidthRatio, height: size * 0.28)
                        .offset(y: size * eyesOffsetY)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
    }

    private var colorOption: AvatarBodyColorOption {
        AvatarBuilderCatalog.bodyColor(by: state.selectedBodyColorId)
    }

    private var eyesOption: AvatarEyesOption {
        AvatarBuilderCatalog.eyes(by: state.selectedEyesId)
    }

    private var eyesWidthRatio: CGFloat {
        switch state.selectedBodyId {
        case "body_02": return 0.42
        case "body_03": return 0.42
        case "body_04": return 0.40
        default: return 0.40
        }
    }

    private var eyesOffsetY: CGFloat {
        switch state.selectedBodyId {
        case "body_02": return -0.05
        case "body_03": return -0.04
        case "body_04": return -0.06
        default: return -0.06
        }
    }
}

// MARK: - Builder Preview (with animations)

struct AvatarPreview: View {
    let state: AvatarBuilderState
    let bodyOption: AvatarBodyOption
    let colorOption: AvatarBodyColorOption
    let eyesOption: AvatarEyesOption
    var bodyAnimationToken: Int = 0
    var eyesAnimationToken: Int = 0

    @State private var bodyScale: CGFloat = 1.0
    @State private var eyesScale: CGFloat = 1.0
    @State private var eyesOpacity: Double = 1.0

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            colorOption.bodyHighlightColor.opacity(0.85),
                            colorOption.bodyColor.opacity(0.18),
                            .clear
                        ],
                        center: .center,
                        startRadius: 8,
                        endRadius: 160
                    )
                )
                .frame(width: 300, height: 300)

            AvatarBodyRenderer(colors: colorOption, bodyId: state.selectedBodyId)
                .frame(width: 230, height: 250)
                .scaleEffect(bodyScale)

            if eyesOption.svg != nil {
                AvatarEyesRenderer(eyes: eyesOption)
                    .frame(width: 155, height: 72)
                    .offset(y: -18)
                    .scaleEffect(eyesScale)
                    .scaleEffect(y: eyesOpacity, anchor: .center) // blink = vertical squash
                    .opacity(eyesOpacity < 0.1 ? 0 : 1)
            }
        }
        .frame(maxWidth: .infinity, minHeight: 290)
        .accessibilityLabel("Preview del avatar: \(bodyOption.name), \(colorOption.name), \(eyesOption.name)")
        .onChange(of: bodyAnimationToken) { _, _ in bounceBody() }
        .onChange(of: eyesAnimationToken) { _, _ in blinkEyes() }
    }

    // MARK: - Body bounce animation
    private func bounceBody() {
        bodyScale = 0.96
        withAnimation(.spring(response: 0.28, dampingFraction: 0.46)) {
            bodyScale = 1.06
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.14) {
            withAnimation(.spring(response: 0.26, dampingFraction: 0.6)) {
                bodyScale = 1.0
            }
        }
    }

    // MARK: - Blink animation for eyes change
    private func blinkEyes() {
        // Close eyes (squash vertically)
        withAnimation(.easeIn(duration: 0.08)) {
            eyesOpacity = 0.0
            eyesScale = 0.9
        }
        // Open eyes with new selection
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                eyesOpacity = 1.0
                eyesScale = 1.05
            }
        }
        // Settle
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.spring(response: 0.2, dampingFraction: 0.7)) {
                eyesScale = 1.0
            }
        }
    }
}

// MARK: - Body Renderer

struct AvatarBodyRenderer: View {
    let colors: AvatarBodyColorOption
    var outlineColor: Color = Color(hex: "550D29")
    var bodyId: String = "body_01"

    var body: some View {
        bodyView
    }

    @ViewBuilder
    private var bodyView: some View {
        switch bodyId {
        case "body_02":
            Body02View(
                bodyColor: colors.bodyColor,
                accentColor: colors.bodyAccentColor,
                highlightColor: colors.bodyHighlightColor,
                outlineColor: outlineColor
            )
        case "body_03":
            Body03View(
                bodyColor: colors.bodyColor,
                accentColor: colors.bodyAccentColor,
                highlightColor: colors.bodyHighlightColor,
                outlineColor: outlineColor
            )
        case "body_04":
            Body04View(
                bodyColor: colors.bodyColor,
                accentColor: colors.bodyAccentColor,
                highlightColor: colors.bodyHighlightColor,
                outlineColor: outlineColor
            )
        default:
            Body01View(
                bodyColor: colors.bodyColor,
                accentColor: colors.bodyAccentColor,
                highlightColor: colors.bodyHighlightColor,
                outlineColor: outlineColor
            )
        }
    }
}

// MARK: - Eyes Renderer

struct AvatarEyesRenderer: View {
    let eyes: AvatarEyesOption

    var body: some View {
        Group {
            if let svg = eyes.svg {
                switch svg {
                case "eyes_02":
                    Eyes02View()
                default:
                    Eyes01View()
                }
            }
        }
    }
}
