import SwiftUI

// MARK: - Curtain Transition

/// The direction of the curtain reveal.
public enum CurtainDirection: Sendable {
    case horizontal, vertical
}

/// A shape that masks a curtain reveal effect.
struct CurtainShape: Shape {
    var progress: CGFloat
    var direction: CurtainDirection

    var animatableData: CGFloat {
        get { progress }
        set { progress = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()
        switch direction {
        case .horizontal:
            let halfWidth = rect.width * progress / 2
            let centerX = rect.midX
            path.addRect(CGRect(x: centerX - halfWidth, y: 0, width: halfWidth * 2, height: rect.height))
        case .vertical:
            let halfHeight = rect.height * progress / 2
            let centerY = rect.midY
            path.addRect(CGRect(x: 0, y: centerY - halfHeight, width: rect.width, height: halfHeight * 2))
        }
        return path
    }
}

/// A modifier that applies a curtain reveal/hide effect.
struct CurtainTransitionModifier: ViewModifier {
    let direction: CurtainDirection
    let isActive: Bool

    func body(content: Content) -> some View {
        content
            .clipShape(CurtainShape(progress: isActive ? 0 : 1, direction: direction))
    }
}

extension AnyTransition {
    /// A curtain transition that splits open from the center.
    public static func curtain(direction: CurtainDirection = .horizontal) -> AnyTransition {
        .modifier(
            active: CurtainTransitionModifier(direction: direction, isActive: true),
            identity: CurtainTransitionModifier(direction: direction, isActive: false)
        )
    }
}

private struct CurtainPreview: View {
    @State private var show = false
    var body: some View {
        VStack {
            Button("Toggle") { withAnimation(.easeInOut(duration: 0.8)) { show.toggle() } }
            if show {
                Image(systemName: "photo.fill")
                    .font(.system(size: 100))
                    .foregroundStyle(.cyan)
                    .transition(.curtain(direction: .horizontal))
            }
        }
    }
}

#Preview {
    CurtainPreview()
}
