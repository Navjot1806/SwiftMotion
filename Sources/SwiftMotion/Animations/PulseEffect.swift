import SwiftUI

// MARK: - Pulse Effect

/// A view modifier that creates a continuous pulsing scale and opacity animation.
public struct PulseEffect: ViewModifier {
    public var minScale: CGFloat
    public var maxScale: CGFloat
    public var duration: Double
    public var autoStart: Bool

    @State private var isPulsing = false

    public init(minScale: CGFloat = 0.95, maxScale: CGFloat = 1.05, duration: Double = 1.0, autoStart: Bool = true) {
        self.minScale = minScale
        self.maxScale = maxScale
        self.duration = duration
        self.autoStart = autoStart
    }

    public func body(content: Content) -> some View {
        content
            .scaleEffect(isPulsing ? maxScale : minScale)
            .opacity(isPulsing ? 1.0 : 0.8)
            .onAppear {
                guard autoStart else { return }
                withAnimation(.easeInOut(duration: duration).repeatForever(autoreverses: true)) {
                    isPulsing = true
                }
            }
    }
}

#Preview {
    Image(systemName: "heart.fill")
        .font(.system(size: 60))
        .foregroundStyle(.red)
        .modifier(PulseEffect())
}
