import SwiftUI

struct AvatarPreview: View {
    let state: AvatarBuilderState
    let bodyOption: AvatarBodyOption
    let colorOption: AvatarBodyColorOption
    let eyesOption: AvatarEyesOption

    var body: some View {
        ZStack {
            // Soft glow background
            Circle()
                .fill(
                    RadialGradient(
                        colors: [colorOption.bodyHighlightColor.opacity(0.6), colorOption.bodyHighlightColor.opacity(0.1)],
                        center: .center,
                        startRadius: 20,
                        endRadius: 160
                    )
                )
                .frame(width: 300, height: 300)

            // Body layer
            AvatarBodyRenderer(colors: colorOption)
                .frame(width: 230, height: 250)

            // Eyes layer — positioned over the face area of body_variant_01
            if eyesOption.svg != nil {
                AvatarEyesRenderer(eyes: eyesOption)
                    .frame(width: 155, height: 65)
                    .offset(y: -18)
            }
        }
        .frame(maxWidth: .infinity)
        .accessibilityLabel("Preview del avatar: \(bodyOption.name), \(colorOption.name), \(eyesOption.name)")
    }
}

// MARK: - Body Renderer using actual SVG paths

struct AvatarBodyRenderer: View {
    let colors: AvatarBodyColorOption
    private let outlineColor = Color(hex: "550D29")

    var body: some View {
        GeometryReader { geo in
            let scale = min(geo.size.width / 1024, geo.size.height / 1024)
            ZStack {
                // All paths from the SVG, rendered as SwiftUI shapes
                AvatarBodyPath.outline
                    .fill(outlineColor)
                AvatarBodyPath.bodyBase
                    .fill(colors.bodyColor)
                AvatarBodyPath.armRight
                    .fill(colors.bodyColor)
                AvatarBodyPath.armLeft
                    .fill(colors.bodyColor)
                AvatarBodyPath.highlight
                    .fill(colors.bodyHighlightColor.opacity(0.9))
                AvatarBodyPath.sideAccentLeft
                    .fill(colors.bodyAccentColor)
                AvatarBodyPath.sideAccentRight
                    .fill(colors.bodyAccentColor)
                AvatarBodyPath.lowerAccent
                    .fill(colors.bodyAccentColor)
                AvatarBodyPath.footHighlightRight
                    .fill(colors.bodyColor)
                AvatarBodyPath.footHighlightLeft
                    .fill(colors.bodyColor)
            }
            .scaleEffect(scale, anchor: .center)
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

// MARK: - Eyes Renderer

struct AvatarEyesRenderer: View {
    let eyes: AvatarEyesOption
    @State private var appear = false

    var body: some View {
        Group {
            if eyes.id == "eyes_variant_01" {
                HStack(spacing: 28) {
                    eyeUnit(pupilOffsetX: 7)
                    eyeUnit(pupilOffsetX: -7)
                }
                .overlay(alignment: .top) {
                    HStack(spacing: 56) {
                        eyebrow
                        eyebrow
                    }
                    .offset(y: -10)
                }
                .scaleEffect(appear ? 1 : 0.7)
                .opacity(appear ? 1 : 0)
                .onAppear {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.55)) {
                        appear = true
                    }
                }
                .onChange(of: eyes.id) { _, _ in
                    appear = false
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.55)) {
                        appear = true
                    }
                }
            }
        }
    }

    private func eyeUnit(pupilOffsetX: CGFloat) -> some View {
        ZStack {
            Circle().fill(.black).frame(width: 52, height: 52)
            Circle().fill(.white).frame(width: 45, height: 45)
            Circle().fill(.black).frame(width: 14, height: 14)
                .offset(x: pupilOffsetX, y: -1)
        }
    }

    private var eyebrow: some View {
        Capsule()
            .fill(.black)
            .frame(width: 36, height: 7)
    }
}

// MARK: - Builder State

struct AvatarBuilderState: Equatable, Codable {
    var selectedBodyId: String
    var selectedBodyColorId: String
    var selectedEyesId: String
}
