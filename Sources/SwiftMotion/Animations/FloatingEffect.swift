import SwiftUI

// MARK: - Floating Effect

/// A view modifier that creates a gentle floating/levitation animation.
public struct FloatingEffect: ViewModifier {
    public var yOffset: CGFloat
    public var xOffset: CGFloat
    public var duration: Double
    public var delay: Double

    @State private var isFloating = false

    public init(yOffset: CGFloat = 10, xOffset: CGFloat = 0, duration: Double = 3.0, delay: Double = 0) {
        self.yOffset = yOffset
        self.xOffset = xOffset
        self.duration = duration
        self.delay = delay
    }

    public func body(content: Content) -> some View {
        content
            .offset(
                x: isFloating ? xOffset : -xOffset,
                y: isFloating ? -yOffset : yOffset
            )
            .onAppear {
                withAnimation(
                    .easeInOut(duration: duration)
                    .repeatForever(autoreverses: true)
                    .delay(delay)
                ) {
                    isFloating = true
                }
            }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        VStack(spacing: 20) {
            Image(systemName: "cloud.fill")
                .font(.system(size: 60))
                .foregroundStyle(.white)
                .modifier(FloatingEffect(yOffset: 15, duration: 2.5))

            Image(systemName: "cloud.fill")
                .font(.system(size: 40))
                .foregroundStyle(.white.opacity(0.7))
                .modifier(FloatingEffect(yOffset: 10, duration: 3.0, delay: 0.5))
        }
    }
}
