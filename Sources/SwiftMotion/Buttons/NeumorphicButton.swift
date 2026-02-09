import SwiftUI

// MARK: - Neumorphic Button

/// A button style with soft UI (neumorphic) dual-shadow design.
public struct NeumorphicButton: ButtonStyle {
    public var backgroundColor: Color
    public var cornerRadius: CGFloat
    public var lightShadowColor: Color
    public var darkShadowColor: Color
    public var shadowRadius: CGFloat

    public init(
        backgroundColor: Color = Color(red: 0.95, green: 0.95, blue: 0.97),
        cornerRadius: CGFloat = 16,
        lightShadowColor: Color = .white,
        darkShadowColor: Color = Color.black.opacity(0.2),
        shadowRadius: CGFloat = 8
    ) {
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.lightShadowColor = lightShadowColor
        self.darkShadowColor = darkShadowColor
        self.shadowRadius = shadowRadius
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(backgroundColor)
                    .shadow(
                        color: configuration.isPressed ? darkShadowColor : lightShadowColor,
                        radius: configuration.isPressed ? shadowRadius * 0.3 : shadowRadius,
                        x: configuration.isPressed ? 2 : -4,
                        y: configuration.isPressed ? 2 : -4
                    )
                    .shadow(
                        color: configuration.isPressed ? lightShadowColor : darkShadowColor,
                        radius: configuration.isPressed ? shadowRadius * 0.3 : shadowRadius,
                        x: configuration.isPressed ? -2 : 4,
                        y: configuration.isPressed ? -2 : 4
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    ZStack {
        Color(red: 0.95, green: 0.95, blue: 0.97).ignoresSafeArea()
        VStack(spacing: 30) {
            Button(action: {}) {
                Label("Neumorphic", systemImage: "hand.tap.fill")
                    .font(.headline)
            }
            .buttonStyle(NeumorphicButton())

            Button(action: {}) {
                Image(systemName: "heart.fill")
                    .font(.title)
                    .foregroundStyle(.red)
            }
            .buttonStyle(NeumorphicButton(cornerRadius: 30))
        }
    }
}
