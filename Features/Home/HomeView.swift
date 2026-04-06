import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var viewModel: HomeViewModel
    @State private var appeared = false

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: AppSpacing.md) {
                    // Hero card with builder avatar
                    AvatarHeroCard(snapshot: viewModel.snapshot, builderState: viewModel.builderState)
                        .scaleEffect(appeared ? 1 : 0.96)
                        .opacity(appeared ? 1 : 0)

                    SectionHeader("Métricas del día", subtitle: "Simple, visual y de un vistazo")

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.sm) {
                        MetricCard(
                            title: "Pasos",
                            value: "\(viewModel.snapshot.health.stepsToday)",
                            goal: viewModel.snapshot.goals.steps,
                            current: viewModel.snapshot.health.stepsToday,
                            icon: "figure.walk",
                            tint: AppColors.aqua
                        )
                        MetricCard(
                            title: "Ejercicio",
                            value: "\(viewModel.snapshot.health.exerciseMinutesToday) min",
                            goal: viewModel.snapshot.goals.exerciseMinutes,
                            current: viewModel.snapshot.health.exerciseMinutesToday,
                            icon: "flame.fill",
                            tint: AppColors.peach
                        )
                        MetricCard(
                            title: "Sueño",
                            value: "\(viewModel.snapshot.health.sleepMinutesLastNight) min",
                            goal: viewModel.snapshot.goals.sleepMinutes,
                            current: viewModel.snapshot.health.sleepMinutesLastNight,
                            icon: "bed.double.fill",
                            tint: AppColors.lavender
                        )
                        MetricCard(
                            title: "Stand",
                            value: "\(viewModel.snapshot.health.standMinutesToday) min",
                            goal: viewModel.snapshot.goals.standMinutes,
                            current: viewModel.snapshot.health.standMinutesToday,
                            icon: "figure.stand",
                            tint: AppColors.mint
                        )
                    }

                    HStack(spacing: AppSpacing.sm) {
                        PillButton(title: viewModel.isLoading ? "Actualizando..." : "Actualizar", icon: "arrow.clockwise", tint: AppColors.aqua) {
                            Task { await viewModel.refresh() }
                        }
                        NavigationLink {
                            CustomizationView()
                        } label: {
                            Text("Personalizar")
                                .font(.system(.body, design: .rounded, weight: .semibold))
                                .foregroundStyle(AppColors.ink)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Capsule().fill(AppColors.yellow.opacity(0.35)))
                        }
                    }

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.footnote)
                            .foregroundStyle(AppColors.coral)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(.horizontal, AppSpacing.md)
                .padding(.vertical, AppSpacing.sm)
            }
            .background(
                LinearGradient(colors: [AppColors.backgroundTop, AppColors.backgroundBottom], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
            )
            .navigationTitle("Hoy")
            .task {
                await viewModel.refresh()
                withAnimation(.easeOut(duration: 0.35)) { appeared = true }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(HomeViewModel(healthKitManager: PreviewHealthKitManager(), snapshotStore: PreviewSnapshotStore()))
}
