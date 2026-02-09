import SwiftUI

// MARK: - Rotate Transition

/// A modifier that rotates a view in and out.
struct RotateTransitionModifier: ViewModifier {
    let degrees: Double
    let anchor: UnitPoint
    let isActive: Bool

    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(isActive ? degrees : 0), anchor: anchor)
            .scaleEffect(isActive ? 0.5 : 1)
            .opacity(isActive ? 0 : 1)
    }
}

extension AnyTransition {
    /// A rotation transition with configurable degrees and anchor.
    public static func motionRotate(degrees: Double = 90, anchor: UnitPoint = .center) -> AnyTransition {
        .modifier(
            active: RotateTransitionModifier(degrees: degrees, anchor: anchor, isActive: true),
            identity: RotateTransitionModifier(degrees: degrees, anchor: anchor, isActive: false)
        )
    }
}

private struct RotatePreview: View {
    @State private var show = false
    var body: some View {
        VStack {
            Button("Toggle") { withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) { show.toggle() } }
            if show {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.red)
                    .frame(width: 200, height: 150)
                    .transition(.motionRotate(degrees: 180))
            }
        }
    }
}

#Preview {
    RotatePreview()
}
