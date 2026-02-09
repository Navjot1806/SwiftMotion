import SwiftUI

// MARK: - Animated Press Button

/// A button style with a tactile press-down scale and shadow animation.
public struct AnimatedPressButton: ButtonStyle {
    public var pressScale: CGFloat
    public var pressOpacity: Double
    public var shadowRadius: CGFloat
    public var backgroundColor: Color
    public var foregroundColor: Color
    public var cornerRadius: CGFloat

    public init(
        pressScale: CGFloat = 0.95,
        pressOpacity: Double = 0.9,
        shadowRadius: CGFloat = 5,
        backgroundColor: Color = .blue,
        foregroundColor: Color = .white,
        cornerRadius: CGFloat = 12
    ) {
        self.pressScale = pressScale
        self.pressOpacity = pressOpacity
        self.shadowRadius = shadowRadius
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.cornerRadius = cornerRadius
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(foregroundColor)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .scaleEffect(configuration.isPressed ? pressScale : 1.0)
            .opacity(configuration.isPressed ? pressOpacity : 1.0)
            .shadow(
                color: backgroundColor.opacity(0.4),
                radius: configuration.isPressed ? 2 : shadowRadius,
                y: configuration.isPressed ? 1 : 4
            )
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

#Preview {
    VStack(spacing: 20) {
        Button("Press Me") { }
            .buttonStyle(AnimatedPressButton())
        Button("Danger") { }
            .buttonStyle(AnimatedPressButton(backgroundColor: .red, cornerRadius: 25))
    }
}
