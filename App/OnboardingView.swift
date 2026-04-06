import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var viewModel: HomeViewModel
    let onContinue: () -> Void

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: AppSpacing.lg) {
                Spacer(minLength: 10)

                AvatarView(
                    status: .idle,
                    expression: .happy,
                    pose: .neutral,
                    style: viewModel.avatarStyle,
                    accessory: viewModel.avatarAccessory,
                    character: viewModel.avatarCharacter,
                    size: 210
                )

                VStack(spacing: AppSpacing.xs) {
                    Text("Una mascota para tu bienestar")
                        .font(AppTypography.hero)
                        .multilineTextAlignment(.center)

                    Text("Conecta HealthKit y mira tu progreso diario en una experiencia adorable, simple y moderna.")
                        .font(AppTypography.body)
                        .foregroundStyle(AppColors.secondaryInk)
                        .multilineTextAlignment(.center)
                }

                PillButton(title: "Permitir HealthKit", icon: "heart.fill", tint: AppColors.aqua) {
                    Task { await viewModel.requestPermissions() }
                }

                Button("Continuar") {
                    onContinue()
                }
                .font(.system(.body, design: .rounded, weight: .semibold))
                .foregroundStyle(AppColors.ink)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Capsule().fill(Color.white.opacity(0.9)))

                Spacer()
            }
            .padding(.horizontal, AppSpacing.lg)
        }
    }
}
