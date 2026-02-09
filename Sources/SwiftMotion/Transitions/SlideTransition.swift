import SwiftUI

// MARK: - Slide Transition

/// A modifier that slides a view in from an edge with a fade.
struct SlideTransitionModifier: ViewModifier {
    let edge: Edge
    let isActive: Bool

    func body(content: Content) -> some View {
        content
            .offset(x: isActive ? xOffset : 0, y: isActive ? yOffset : 0)
            .opacity(isActive ? 0 : 1)
    }

    private var xOffset: CGFloat {
        switch edge {
        case .leading: return -300
        case .trailing: return 300
        default: return 0
        }
    }

    private var yOffset: CGFloat {
        switch edge {
        case .top: return -300
        case .bottom: return 300
        default: return 0
        }
    }
}

extension AnyTransition {
    /// A slide transition from the specified edge with a fade.
    public static func motionSlide(edge: Edge = .leading) -> AnyTransition {
        .modifier(
            active: SlideTransitionModifier(edge: edge, isActive: true),
            identity: SlideTransitionModifier(edge: edge, isActive: false)
        )
    }
}

private struct SlidePreview: View {
    @State private var show = false
    var body: some View {
        VStack {
            Button("Toggle") { withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) { show.toggle() } }
            if show {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.blue)
                    .frame(width: 200, height: 150)
                    .transition(.motionSlide(edge: .leading))
            }
        }
    }
}

#Preview {
    SlidePreview()
}
