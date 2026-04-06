import SwiftUI

struct CustomizationView: View {
    @EnvironmentObject private var viewModel: HomeViewModel
    @State private var builderState: AvatarBuilderState
    @State private var bodyAnimTrigger = false
    @State private var eyesAnimTrigger = false

    init() {
        _builderState = State(initialValue: AvatarBuilderState(
            selectedBodyId: AvatarBuilderCatalog.defaultBodyId,
            selectedBodyColorId: AvatarBuilderCatalog.defaultBodyColorId,
            selectedEyesId: AvatarBuilderCatalog.defaultEyesId
        ))
    }

    private var currentBody: AvatarBodyOption {
        AvatarBuilderCatalog.body(by: builderState.selectedBodyId)
    }
    private var currentColor: AvatarBodyColorOption {
        AvatarBuilderCatalog.bodyColor(by: builderState.selectedBodyColorId)
    }
    private var currentEyes: AvatarEyesOption {
        AvatarBuilderCatalog.eyes(by: builderState.selectedEyesId)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: AppSpacing.lg) {
                // Header
                Text("Avatar")
                    .font(AppTypography.hero)
                    .foregroundStyle(AppColors.ink)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // Preview
                VStack(spacing: AppSpacing.xs) {
                    Text("Preview")
                        .font(.system(.subheadline, design: .rounded, weight: .medium))
                        .foregroundStyle(AppColors.secondaryInk)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    AvatarPreview(
                        state: builderState,
                        bodyOption: currentBody,
                        colorOption: currentColor,
                        eyesOption: currentEyes
                    )
                    .scaleEffect(bodyAnimTrigger ? 0.94 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.5), value: bodyAnimTrigger)
                    .padding(.vertical, AppSpacing.md)
                }

                // Body selector
                sectionHeader("Cuerpo")
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: AppSpacing.xs) {
                        ForEach(AvatarBuilderCatalog.bodies) { body in
                            BodyChip(
                                name: body.name,
                                isSelected: builderState.selectedBodyId == body.id
                            ) {
                                builderState.selectedBodyId = body.id
                                triggerBodyBounce()
                            }
                        }
                    }
                }

                // Color selector
                sectionHeader("Color")
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: AppSpacing.xs), count: 5), spacing: AppSpacing.sm) {
                    ForEach(AvatarBuilderCatalog.bodyColors) { color in
                        ColorSwatch(
                            color: color,
                            isSelected: builderState.selectedBodyColorId == color.id
                        ) {
                            builderState.selectedBodyColorId = color.id
                            triggerBodyBounce()
                        }
                    }
                }

                // Eyes selector
                sectionHeader("Ojos")
                HStack(spacing: AppSpacing.sm) {
                    ForEach(AvatarBuilderCatalog.eyes) { eyes in
                        EyesChip(
                            name: eyes.name,
                            hasEyes: eyes.svg != nil,
                            isSelected: builderState.selectedEyesId == eyes.id
                        ) {
                            builderState.selectedEyesId = eyes.id
                            triggerEyesPop()
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Spacer(minLength: AppSpacing.xl)
            }
            .padding(.horizontal, AppSpacing.md)
            .padding(.top, AppSpacing.md)
        }
        .background(
            LinearGradient(colors: [AppColors.backgroundTop, AppColors.backgroundBottom], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        )
        .onChange(of: builderState) { _, newState in
            viewModel.updateBuilderState(newState)
        }
        .onAppear {
            if let saved = viewModel.builderState {
                builderState = saved
            }
        }
    }

    // MARK: - Helpers

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.system(.subheadline, design: .rounded, weight: .medium))
            .foregroundStyle(AppColors.secondaryInk)
            .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func triggerBodyBounce() {
        bodyAnimTrigger = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            bodyAnimTrigger = false
        }
    }

    private func triggerEyesPop() {
        eyesAnimTrigger.toggle()
    }
}

// MARK: - Sub-components

private struct BodyChip: View {
    let name: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(name)
                .font(.system(.subheadline, design: .rounded, weight: .semibold))
                .foregroundStyle(isSelected ? .white : AppColors.ink)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .background(
                    Capsule().fill(isSelected ? AppColors.ink : Color(.systemGray6))
                )
        }
        .buttonStyle(.plain)
    }
}

private struct ColorSwatch: View {
    let color: AvatarBodyColorOption
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Circle()
                    .fill(color.bodyColor)
                    .frame(width: 44, height: 44)
                    .overlay(
                        Circle()
                            .stroke(Color.white, lineWidth: isSelected ? 3 : 0)
                    )
                    .overlay(
                        Circle()
                            .stroke(color.bodyAccentColor, lineWidth: isSelected ? 2 : 0)
                            .padding(-2)
                    )
                    .shadow(color: isSelected ? color.bodyColor.opacity(0.4) : .clear, radius: 6)
                    .scaleEffect(isSelected ? 1.08 : 1.0)
                    .animation(.spring(response: 0.25, dampingFraction: 0.6), value: isSelected)

                Text(color.name)
                    .font(.system(size: 10, weight: .medium, design: .rounded))
                    .foregroundStyle(AppColors.secondaryInk)
                    .lineLimit(1)
            }
            .padding(.vertical, 6)
            .padding(.horizontal, 4)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(isSelected ? Color(.systemGray6) : .clear)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct EyesChip: View {
    let name: String
    let hasEyes: Bool
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: hasEyes ? "eye" : "eye.slash")
                    .font(.system(size: 14, weight: .semibold))
                Text(name)
                    .font(.system(.subheadline, design: .rounded, weight: .semibold))
            }
            .foregroundStyle(isSelected ? .white : AppColors.ink)
            .padding(.horizontal, 18)
            .padding(.vertical, 10)
            .background(
                Capsule().fill(isSelected ? AppColors.ink : Color(.systemGray6))
            )
        }
        .buttonStyle(.plain)
    }
}
