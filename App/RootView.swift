import SwiftUI

struct RootView: View {
    @AppStorage(AppGroup.hasOnboardedKey) private var hasOnboarded = false

    var body: some View {
        if hasOnboarded {
            MainTabView()
        } else {
            OnboardingView {
                hasOnboarded = true
            }
        }
    }
}
