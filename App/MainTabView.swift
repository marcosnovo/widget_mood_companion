import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }
            CustomizationView()
                .tabItem {
                    Label("Avatar", systemImage: "face.smiling.fill")
                }
            SettingsView()
                .tabItem {
                    Label("Ajustes", systemImage: "gearshape.fill")
                }
        }
        .tint(AppColors.aqua)
    }
}
