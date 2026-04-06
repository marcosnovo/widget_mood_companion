import WidgetKit
import SwiftUI

struct AvatarEntry: TimelineEntry {
    let date: Date
    let snapshot: AvatarSnapshot
    let builderState: AvatarBuilderState?
}

struct AvatarTimelineProvider: TimelineProvider {
    private let store = SnapshotStore()

    func placeholder(in context: Context) -> AvatarEntry {
        AvatarEntry(date: .now, snapshot: Mocks.greatSnapshot, builderState: nil)
    }

    func getSnapshot(in context: Context, completion: @escaping (AvatarEntry) -> Void) {
        let snapshot = store.loadSnapshot() ?? Mocks.greatSnapshot
        let bs = store.loadBuilderState()
        completion(AvatarEntry(date: .now, snapshot: snapshot, builderState: bs))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<AvatarEntry>) -> Void) {
        let base = store.loadSnapshot() ?? Mocks.greatSnapshot
        let bs = store.loadBuilderState()
        var entries: [AvatarEntry] = []

        for hourOffset in [0, 2, 4, 6] {
            let date = Calendar.current.date(byAdding: .hour, value: hourOffset, to: .now) ?? .now
            let variedPose: AvatarPose = (hourOffset % 4 == 0 && base.status != .sleeping) ? .stretch : base.pose
            let snapshot = AvatarSnapshot(
                status: base.status, expression: base.expression, pose: variedPose,
                style: base.style, accessory: base.accessory, character: base.character,
                health: base.health, goals: base.goals, lastUpdated: base.lastUpdated
            )
            entries.append(AvatarEntry(date: date, snapshot: snapshot, builderState: bs))
        }

        let nextRefresh = Calendar.current.date(byAdding: .hour, value: 2, to: .now) ?? .now.addingTimeInterval(7200)
        completion(Timeline(entries: entries, policy: .after(nextRefresh)))
    }
}

struct AvatarWidget: Widget {
    let kind: String = "AvatarWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: AvatarTimelineProvider()) { entry in
            AvatarWidgetView(entry: entry)
        }
        .configurationDisplayName("Avatar de bienestar")
        .description("Mira tu estado diario y progreso sin abrir la app.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Widget View

struct AvatarWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let entry: AvatarEntry

    var body: some View {
        switch family {
        case .systemSmall:
            smallWidget
        case .systemMedium:
            mediumWidget
        default:
            mediumWidget
        }
    }

    // MARK: Small — Avatar with progress ring

    private var smallWidget: some View {
        VStack(spacing: 6) {
            ZStack {
                // Progress ring
                Circle()
                    .stroke(entry.snapshot.status.accentColor.opacity(0.2), lineWidth: 4)
                    .frame(width: 86, height: 86)
                Circle()
                    .trim(from: 0, to: overallProgress)
                    .stroke(entry.snapshot.status.accentColor, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .frame(width: 86, height: 86)
                    .rotationEffect(.degrees(-90))

                // Avatar
                builderAvatarSmall
                    .frame(width: 66, height: 66)
            }

            Text(entry.snapshot.status.shortText)
                .font(.system(.caption2, design: .rounded, weight: .bold))
                .foregroundStyle(AppColors.ink)
                .lineLimit(1)
        }
        .padding(10)
        .containerBackground(for: .widget) {
            LinearGradient(
                colors: [entry.snapshot.status.accentColor.opacity(0.12), Color(.systemBackground)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        }
    }

    // MARK: Medium — Avatar + metrics with progress bars

    private var mediumWidget: some View {
        HStack(spacing: 12) {
            VStack(spacing: 4) {
                builderAvatarSmall
                    .frame(width: 80, height: 80)

                Text(entry.snapshot.status.shortText)
                    .font(.system(.caption2, design: .rounded, weight: .bold))
                    .foregroundStyle(AppColors.ink)
                    .lineLimit(1)
            }

            VStack(alignment: .leading, spacing: 6) {
                widgetMetricRow("Pasos", value: entry.snapshot.health.stepsToday, goal: entry.snapshot.goals.steps, tint: AppColors.aqua)
                widgetMetricRow("Ejercicio", value: entry.snapshot.health.exerciseMinutesToday, goal: entry.snapshot.goals.exerciseMinutes, tint: AppColors.peach, suffix: "min")
                widgetMetricRow("Sueño", value: entry.snapshot.health.sleepMinutesLastNight, goal: entry.snapshot.goals.sleepMinutes, tint: AppColors.lavender, suffix: "min")
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .containerBackground(for: .widget) {
            LinearGradient(
                colors: [entry.snapshot.status.accentColor.opacity(0.10), Color(.systemBackground)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        }
    }

    // MARK: - Helpers

    @ViewBuilder
    private var builderAvatarSmall: some View {
        if let bs = entry.builderState {
            let color = AvatarBuilderCatalog.bodyColor(by: bs.selectedBodyColorId)
            let eyes = AvatarBuilderCatalog.eyes(by: bs.selectedEyesId)

            ZStack {
                AvatarBodyRenderer(colors: color)
                if eyes.svg != nil {
                    AvatarEyesRenderer(eyes: eyes)
                        .frame(width: 40, height: 17)
                        .offset(y: -4)
                }
            }
        } else {
            AvatarView(
                status: entry.snapshot.status,
                expression: entry.snapshot.expression,
                pose: entry.snapshot.pose,
                style: entry.snapshot.style,
                accessory: entry.snapshot.accessory
            )
        }
    }

    private var overallProgress: Double {
        let h = entry.snapshot.health
        let g = entry.snapshot.goals
        let scores = [
            g.steps > 0 ? Double(h.stepsToday) / Double(g.steps) : 0,
            g.exerciseMinutes > 0 ? Double(h.exerciseMinutesToday) / Double(g.exerciseMinutes) : 0,
            g.sleepMinutes > 0 ? Double(h.sleepMinutesLastNight) / Double(g.sleepMinutes) : 0,
            g.standMinutes > 0 ? Double(h.standMinutesToday) / Double(g.standMinutes) : 0,
        ]
        return min(scores.reduce(0, +) / Double(scores.count), 1.0)
    }

    private func widgetMetricRow(_ title: String, value: Int, goal: Int, tint: Color, suffix: String = "") -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack {
                Text(title)
                    .font(.system(.caption2, design: .rounded))
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(value)\(suffix.isEmpty ? "" : " \(suffix)")")
                    .font(.system(.caption2, design: .rounded, weight: .bold))
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(tint.opacity(0.15)).frame(height: 4)
                    Capsule().fill(tint).frame(width: geo.size.width * min(goal > 0 ? Double(value) / Double(goal) : 0, 1.0), height: 4)
                }
            }
            .frame(height: 4)
        }
    }
}

#Preview(as: .systemSmall) {
    AvatarWidget()
} timeline: {
    AvatarEntry(date: .now, snapshot: Mocks.greatSnapshot, builderState: AvatarBuilderState(
        selectedBodyId: AvatarBuilderCatalog.defaultBodyId,
        selectedBodyColorId: "yellow_01",
        selectedEyesId: "eyes_variant_01"
    ))
}

#Preview(as: .systemMedium) {
    AvatarWidget()
} timeline: {
    AvatarEntry(date: .now, snapshot: Mocks.greatSnapshot, builderState: AvatarBuilderState(
        selectedBodyId: AvatarBuilderCatalog.defaultBodyId,
        selectedBodyColorId: "mint_01",
        selectedEyesId: "eyes_variant_01"
    ))
}
