import SwiftUI

// MARK: - Blur Transition

/// A modifier that blurs a view in and out.
struct BlurTransitionModifier: ViewModifier {
    let radius: CGFloat
    let isActive: Bool

    func body(content: Content) -> some View {
        content
            .blur(radius: isActive ? radius : 0)
            .opacity(isActive ? 0 : 1)
    }
}

extension AnyTransition {
    /// A blur transition with configurable radius.
    public static func motionBlur(radius: CGFloat = 20) -> AnyTransition {
        .modifier(
            active: BlurTransitionModifier(radius: radius, isActive: true),
            identity: BlurTransitionModifier(radius: radius, isActive: false)
        )
    }
}

private struct BlurPreview: View {
    @State private var show = false
    var body: some View {
        VStack {
            Button("Toggle") { withAnimation(.easeInOut(duration: 0.5)) { show.toggle() } }
            if show {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.orange)
                    .frame(width: 200, height: 150)
                    .overlay(Text("Blur!").foregroundStyle(.white))
                    .transition(.motionBlur(radius: 25))
            }
        }
    }
}

#Preview {
    BlurPreview()
}
