import SwiftUI

// MARK: - Flip Transition

/// A modifier that applies a 3D flip effect.
struct FlipTransitionModifier: ViewModifier {
    let angle: Double
    let axis: Axis

    func body(content: Content) -> some View {
        content
            .rotation3DEffect(
                .degrees(angle),
                axis: axis == .horizontal ? (x: 0, y: 1, z: 0) : (x: 1, y: 0, z: 0),
                perspective: 0.5
            )
            .opacity(abs(angle) > 90 ? 0 : 1)
    }
}

extension AnyTransition {
    /// A 3D flip transition on the specified axis.
    public static func flip(axis: Axis = .horizontal) -> AnyTransition {
        .modifier(
            active: FlipTransitionModifier(angle: 180, axis: axis),
            identity: FlipTransitionModifier(angle: 0, axis: axis)
        )
    }
}

private struct FlipTransitionPreview: View {
    @State private var show = false
    var body: some View {
        VStack {
            Button("Toggle") { withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) { show.toggle() } }
            if show {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.purple)
                    .frame(width: 200, height: 150)
                    .overlay(Text("Flipped!").foregroundStyle(.white))
                    .transition(.flip())
            }
        }
    }
}

#Preview {
    FlipTransitionPreview()
}
