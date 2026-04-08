import SwiftUI

// MARK: - Appearance Mode

enum AppearanceMode: String, CaseIterable, Codable {
    case system = "system"
    case light = "light"
    case dark = "dark"
    
    var displayName: String {
        switch self {
        case .system: return NSLocalizedString("settings.appearance.system", comment: "System")
        case .light: return NSLocalizedString("settings.appearance.light", comment: "Light")
        case .dark: return NSLocalizedString("settings.appearance.dark", comment: "Dark")
        }
    }
    
    var icon: String {
        switch self {
        case .system: return "circle.lefthalf.filled"
        case .light: return "sun.max.fill"
        case .dark: return "moon.fill"
        }
    }
    
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}

// MARK: - App Language

enum AppLanguage: String, CaseIterable, Codable {
    case spanish = "es"
    case english = "en"
    
    var displayName: String {
        switch self {
        case .spanish: return "Español"
        case .english: return "English"
        }
    }
    
    var flag: String {
        switch self {
        case .spanish: return "🇪🇸"
        case .english: return "🇬🇧"
        }
    }
}

// MARK: - Settings Store

final class SettingsStore: ObservableObject {
    static let shared = SettingsStore()
    
    private let defaults = UserDefaults(suiteName: AppGroup.id) ?? .standard
    
    @Published var appearance: AppearanceMode {
        didSet { defaults.set(appearance.rawValue, forKey: "app_appearance") }
    }
    
    @Published var language: AppLanguage {
        didSet { defaults.set(language.rawValue, forKey: "app_language") }
    }
    
    private init() {
        let savedAppearance = UserDefaults(suiteName: AppGroup.id)?
            .string(forKey: "app_appearance") ?? "system"
        self.appearance = AppearanceMode(rawValue: savedAppearance) ?? .system
        
        let savedLanguage = UserDefaults(suiteName: AppGroup.id)?
            .string(forKey: "app_language") ?? "es"
        self.language = AppLanguage(rawValue: savedLanguage) ?? .spanish
    }
}

// MARK: - Settings View

struct SettingsView: View {
    @StateObject private var settings = SettingsStore.shared
    @State private var animateAppearance = false
    @State private var animateLanguage = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                // Header
                headerSection
                
                // Appearance Section
                appearanceSection
                
                // Language Section
                languageSection
                
                // App Info
                appInfoSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 40)
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
    }
    
    // MARK: - Header
    
    private var headerSection: some View {
        VStack(spacing: 4) {
            Text("Ajustes")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("Personaliza tu experiencia")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
    
    // MARK: - Appearance Section
    
    private var appearanceSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel("Apariencia")
            
            HStack(spacing: 10) {
                ForEach(AppearanceMode.allCases, id: \.self) { mode in
                    AppearanceCard(
                        mode: mode,
                        isSelected: settings.appearance == mode
                    ) {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            settings.appearance = mode
                            animateAppearance = true
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            animateAppearance = false
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Language Section
    
    private var languageSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel("Idioma")
            
            VStack(spacing: 0) {
                ForEach(Array(AppLanguage.allCases.enumerated()), id: \.element) { index, lang in
                    LanguageRow(
                        language: lang,
                        isSelected: settings.language == lang
                    ) {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            settings.language = lang
                        }
                    }
                    
                    if index < AppLanguage.allCases.count - 1 {
                        Divider()
                            .padding(.leading, 52)
                    }
                }
            }
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
    }
    
    // MARK: - App Info Section
    
    private var appInfoSection: some View {
        VStack(spacing: 12) {
            sectionLabel("Información")
            
            VStack(spacing: 0) {
                infoRow(icon: "info.circle.fill", label: "Versión", value: "1.0.0", color: .blue)
                Divider().padding(.leading, 52)
                infoRow(icon: "hammer.fill", label: "Build", value: "1", color: .orange)
            }
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
    }
    
    // MARK: - Helpers
    
    private func sectionLabel(_ text: String) -> some View {
        Text(text.uppercased())
            .font(.system(size: 13, weight: .semibold, design: .rounded))
            .foregroundStyle(.secondary)
            .padding(.leading, 4)
    }
    
    private func infoRow(icon: String, label: String, value: String, color: Color) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(color)
                .frame(width: 28)
            
            Text(label)
                .font(.system(size: 16, weight: .medium))
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15, design: .monospaced))
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

// MARK: - Appearance Card

private struct AppearanceCard: View {
    let mode: AppearanceMode
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                // Mini preview
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(previewBackground)
                        .frame(height: 52)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .strokeBorder(
                                    isSelected ? Color.accentColor : Color.clear,
                                    lineWidth: 2.5
                                )
                        )
                    
                    Image(systemName: mode.icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(previewForeground)
                        .symbolEffect(.bounce, value: isSelected)
                }
                
                Text(mode.displayName)
                    .font(.system(size: 13, weight: isSelected ? .semibold : .regular, design: .rounded))
                    .foregroundStyle(isSelected ? .primary : .secondary)
                
                // Selection indicator
                Circle()
                    .fill(isSelected ? Color.accentColor : Color(.tertiarySystemFill))
                    .frame(width: 8, height: 8)
                    .scaleEffect(isSelected ? 1.0 : 0.7)
            }
            .padding(.vertical, 14)
            .padding(.horizontal, 8)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(isSelected ? Color.accentColor.opacity(0.08) : Color(.tertiarySystemFill).opacity(0.5))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .strokeBorder(
                        isSelected ? Color.accentColor.opacity(0.3) : Color.clear,
                        lineWidth: 1.5
                    )
            )
        }
        .buttonStyle(.plain)
    }
    
    private var previewBackground: Color {
        switch mode {
        case .light: return Color(.systemBackground)
        case .dark: return Color(.darkGray)
        case .system: return Color(.secondarySystemBackground)
        }
    }
    
    private var previewForeground: Color {
        switch mode {
        case .light: return .orange
        case .dark: return .indigo
        case .system: return .accentColor
        }
    }
}

// MARK: - Language Row

private struct LanguageRow: View {
    let language: AppLanguage
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Text(language.flag)
                    .font(.system(size: 24))
                    .frame(width: 28)
                
                Text(language.displayName)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.primary)
                
                Spacer()
                
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(.green)
                        .transition(.scale.combined(with: .opacity))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        SettingsView()
    }
}
