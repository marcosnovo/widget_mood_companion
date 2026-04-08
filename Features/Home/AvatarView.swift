import SwiftUI

struct AvatarView: View {
    let state: AvatarBuilderState
    var size: CGFloat = 120

    var body: some View {
        AvatarCompositeView(state: state)
            .frame(width: size, height: size)
    }
}
