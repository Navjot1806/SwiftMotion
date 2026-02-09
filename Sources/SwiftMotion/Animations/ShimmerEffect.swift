import SwiftUI

// MARK: - Shimmer Effect

/// A view modifier that adds a shimmering light sweep animation.
public struct ShimmerEffect: ViewModifier {
    public var color: Color
    public var highlightOpacity: Double
    public var duration: Double
    public var angle: Double

    @State private var phase: CGFloat = -1

    public init(color: Color = .white, highlightOpacity: Double = 0.6, duration: Double = 1.5, angle: Double = 30) {
        self.color = color
        self.highlightOpacity = highlightOpacity
        self.duration = duration
        self.angle = angle
    }

    public func body(content: Content) -> some View {
        content
            .overlay(
                GeometryReader { geometry in
                    let width = geometry.size.width
                    LinearGradient(
                        gradient: Gradient(colors: [
                            color.opacity(0),
                            color.opacity(highlightOpacity),
                            color.opacity(0)
                        ]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: width * 0.6)
                    .rotationEffect(.degrees(angle))
                    .offset(x: phase * width * 1.6 - width * 0.3)
                }
            )
            .clipped()
            .onAppear {
                withAnimation(.linear(duration: duration).repeatForever(autoreverses: false)) {
                    phase = 1
                }
            }
    }
}

#Preview {
    RoundedRectangle(cornerRadius: 12)
        .fill(Color.gray.opacity(0.3))
        .frame(width: 200, height: 40)
        .modifier(ShimmerEffect())
}
