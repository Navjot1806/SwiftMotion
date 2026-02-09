import SwiftUI

// MARK: - Scale Transition

/// A modifier that scales a view from a specified anchor point.
struct ScaleTransitionModifier: ViewModifier {
    let scale: CGFloat
    let anchor: UnitPoint

    func body(content: Content) -> some View {
        content
            .scaleEffect(scale, anchor: anchor)
            .opacity(scale < 0.5 ? 0 : 1)
    }
}

extension AnyTransition {
    /// A scale transition from the specified anchor point.
    public static func motionScale(anchor: UnitPoint = .center, minScale: CGFloat = 0.01) -> AnyTransition {
        .modifier(
            active: ScaleTransitionModifier(scale: minScale, anchor: anchor),
            identity: ScaleTransitionModifier(scale: 1, anchor: anchor)
        )
    }
}

private struct ScalePreview: View {
    @State private var show = false
    var body: some View {
        VStack {
            Button("Toggle") { withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) { show.toggle() } }
            if show {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.green)
                    .frame(width: 200, height: 150)
                    .transition(.motionScale(anchor: .bottom))
            }
        }
    }
}

#Preview {
    ScalePreview()
}
