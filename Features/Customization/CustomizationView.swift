import SwiftUI
import WidgetKit

enum BuilderTab: String, CaseIterable {
    case body = "Cuerpo"
    case eyes = "Ojos"
}

struct CustomizationView: View {
    @State private var state: AvatarBuilderState = AvatarBuilderState.load() ?? .default
    @State private var selectedTab: BuilderTab = .body
    @State private var saved = false

    private var currentColor: BodyColorOption {
        AvatarBuilderCatalog.bodyColor(by: state.selectedBodyColorId)
    }

    var body: some View {
        VStack(spacing: 0) {
            // MARK: Preview
            AvatarCompositeView(state: state)
                .frame(height: 260)
                .frame(maxWidth: .infinity)
                .padding(.top, 24)
                .padding(.bottom, 12)

            // MARK: Tab Picker
            Picker("", selection: $selectedTab) {
                ForEach(BuilderTab.allCases, id: \.self) { tab in
                    Text(tab.rawValue).tag(tab)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 20)
            .padding(.bottom, 16)

            // MARK: Tab Content
            ScrollView(.vertical, showsIndicators: false) {
                switch selectedTab {
                case .body:
                    bodyTabContent
                case .eyes:
                    eyesTabContent
                }
            }

            Spacer(minLength: 8)

            // MARK: Save Button
            Button(action: saveAvatar) {
                Text(saved ? "¡Guardado!" : "Guardar avatar")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal, 20)
            .padding(.bottom, 24)
        }
        .navigationTitle("Personalizar")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Body Tab

    private var bodyTabContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Tipo de cuerpo")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 20)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(AvatarBuilderCatalog.bodies) { bodyOpt in
                        bodyThumbnail(for: bodyOpt)
                    }
                }
                .padding(.horizontal, 20)
            }

            Text("Color")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 20)

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 5), spacing: 12) {
                ForEach(AvatarBuilderCatalog.colors) { color in
                    colorSwatch(for: color)
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private func bodyThumbnail(for bodyOpt: BodyOption) -> some View {
        let isSelected = state.selectedBodyId == bodyOpt.id
        AvatarCompositeView(
            state: AvatarBuilderState(
                selectedBodyId: bodyOpt.id,
                selectedBodyColorId: state.selectedBodyColorId,
                selectedEyesId: state.selectedEyesId
            )
        )
        .frame(width: 64, height: 64)
        .padding(6)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected ? Color.accentColor.opacity(0.15) : Color.clear)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.accentColor : Color.clear, lineWidth: 2)
        )
        .onTapGesture {
            state.selectedBodyId = bodyOpt.id
        }
    }

    @ViewBuilder
    private func colorSwatch(for color: BodyColorOption) -> some View {
        let isSelected = state.selectedBodyColorId == color.id
        Circle()
            .fill(color.body)
            .frame(width: 44, height: 44)
            .overlay(
                Circle()
                    .stroke(isSelected ? Color.primary : Color.clear, lineWidth: 3)
                    .padding(-3)
            )
            .onTapGesture {
                state.selectedBodyColorId = color.id
            }
    }

    // MARK: - Eyes Tab

    private var eyesTabContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Tipo de ojos")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 20)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(AvatarBuilderCatalog.eyeVariants) { eyeOpt in
                        eyeThumbnail(for: eyeOpt)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private func eyeThumbnail(for eyeOpt: EyesOption) -> some View {
        let isSelected = state.selectedEyesId == eyeOpt.id
        AvatarCompositeView(
            state: AvatarBuilderState(
                selectedBodyId: state.selectedBodyId,
                selectedBodyColorId: state.selectedBodyColorId,
                selectedEyesId: eyeOpt.id
            )
        )
        .frame(width: 64, height: 64)
        .padding(6)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected ? Color.accentColor.opacity(0.15) : Color.clear)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.accentColor : Color.clear, lineWidth: 2)
        )
        .onTapGesture {
            state.selectedEyesId = eyeOpt.id
        }
    }

    // MARK: - Save

    private func saveAvatar() {
        state.save()
        WidgetCenter.shared.reloadAllTimelines()
        saved = true
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            saved = false
        }
    }
}
