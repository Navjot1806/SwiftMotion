import SwiftUI

// MARK: - Bounce Effect

/// A view modifier that creates a vertical bounce animation with spring physics.
public struct BounceEffect: ViewModifier {
    @Binding public var trigger: Bool
    public var height: CGFloat
    public var duration: Double

    @State private var isBouncing = false

    public init(trigger: Binding<Bool>, height: CGFloat = 20, duration: Double = 0.6) {
        self._trigger = trigger
        self.height = height
        self.duration = duration
    }

    public func body(content: Content) -> some View {
        content
            .offset(y: isBouncing ? -height : 0)
            .animation(.spring(response: duration, dampingFraction: 0.3), value: isBouncing)
            .onChange(of: trigger) { newValue in
                guard newValue else { return }
                isBouncing = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                    isBouncing = false
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + duration + 0.3) {
                    trigger = false
                }
            }
    }
}

private struct BouncePreview: View {
    @State private var bounce = false
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "basketball.fill")
                .font(.system(size: 50))
                .foregroundStyle(.orange)
                .modifier(BounceEffect(trigger: $bounce))
            Button("Bounce") { bounce = true }
        }
    }
}

#Preview {
    BouncePreview()
}
