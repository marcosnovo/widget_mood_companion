import SwiftUI

struct SectionHeader: View {
    let title: String
    let subtitle: String?

    init(_ title: String, subtitle: String? = nil) {
        self.title = title
        self.subtitle = subtitle
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(AppTypography.title)
                .foregroundStyle(AppColors.ink)
            if let subtitle {
                Text(subtitle)
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundStyle(AppColors.secondaryInk)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct PillButton: View {
    let title: String
    let icon: String?
    let tint: Color
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon {
                    Image(systemName: icon)
                }
                Text(title)
            }
            .font(.system(.body, design: .rounded, weight: .semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(
                Capsule().fill(
                    LinearGradient(colors: [tint, tint.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Hero Card with Builder Avatar

struct AvatarHeroCard: View {
    let snapshot: AvatarSnapshot
    let builderState: AvatarBuilderState?

    @State private var avatarScale: CGFloat = 1.0

    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            if let bs = builderState {
                AvatarCompositeView(state: bs)
                    .frame(width: 200, height: 200)
                    .scaleEffect(avatarScale)
                    .onTapGesture { tapBounce() }
            } else {
                AvatarCompositeView(state: .default)
                    .frame(width: 200, height: 200)
                    .scaleEffect(avatarScale)
                    .onTapGesture { tapBounce() }
            }

            Text(snapshot.status.shortText)
                .font(AppTypography.hero)
                .foregroundStyle(AppColors.ink)
                .multilineTextAlignment(.center)

            Text(snapshot.status.supportiveText)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.secondaryInk)

            Text(snapshot.health.progressSummary(goals: snapshot.goals))
                .font(.system(.footnote, design: .rounded, weight: .bold))
                .foregroundStyle(snapshot.status.accentColor)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(Capsule().fill(snapshot.status.accentColor.opacity(0.17)))
        }
        .padding(AppSpacing.lg)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [snapshot.status.accentColor.opacity(0.28), AppColors.card],
                        startPoint: .topLeading, endPoint: .bottomTrailing
                    )
                )
        )
        .overlay(alignment: .topTrailing) {
            Circle()
                .fill(Color.white.opacity(0.55))
                .frame(width: 72, height: 72)
                .offset(x: 20, y: -16)
        }
    }

    // MARK: - Tap bounce animation (visual only)
    private func tapBounce() {
        withAnimation(.spring(response: 0.2, dampingFraction: 0.4)) {
            avatarScale = 1.12
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                avatarScale = 0.95
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) {
                avatarScale = 1.0
            }
        }
    }
}

// MARK: - Metric Card with Progress Bar

struct MetricCard: View {
    let title: String
    let value: String
    let goal: Int
    let current: Int
    let icon: String
    let tint: Color

    private var progress: Double {
        guard goal > 0 else { return 0 }
        return min(Double(current) / Double(goal), 1.0)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.system(.caption, design: .rounded, weight: .semibold))
                .foregroundStyle(AppColors.secondaryInk)

            Text(value)
                .font(AppTypography.metric)
                .foregroundStyle(AppColors.ink)
                .contentTransition(.numericText())

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(tint.opacity(0.15))
                        .frame(height: 6)

                    Capsule()
                        .fill(
                            LinearGradient(colors: [tint, tint.opacity(0.7)], startPoint: .leading, endPoint: .trailing)
                        )
                        .frame(width: geo.size.width * progress, height: 6)
                        .animation(.spring(response: 0.5), value: progress)
                }
            }
            .frame(height: 6)

            Text("Meta \(goal)")
                .font(.system(.footnote, design: .rounded))
                .foregroundStyle(AppColors.secondaryInk)
        }
        .padding(AppSpacing.sm)
        .frame(maxWidth: .infinity, minHeight: 130, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                .fill(tint.opacity(0.08))
                .shadow(color: Color.black.opacity(0.04), radius: 12, x: 0, y: 6)
        )
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.xl, style: .continuous)
                .stroke(Color.white.opacity(0.65), lineWidth: 1)
        )
    }
}
