import SwiftUI

// MARK: - Glassmorphism Card

/// A card with a frosted glass effect using material backgrounds.
public struct GlassmorphismCard<Content: View>: View {
    public var content: () -> Content
    public var cornerRadius: CGFloat
    public var blurRadius: CGFloat
    public var glassOpacity: Double
    public var borderWidth: CGFloat
    public var borderColor: Color

    public init(
        cornerRadius: CGFloat = 20,
        blurRadius: CGFloat = 10,
        glassOpacity: Double = 0.2,
        borderWidth: CGFloat = 0.5,
        borderColor: Color = .white.opacity(0.3),
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.blurRadius = blurRadius
        self.glassOpacity = glassOpacity
        self.borderWidth = borderWidth
        self.borderColor = borderColor
        self.content = content
    }

    public var body: some View {
        content()
            .padding()
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        .white.opacity(glassOpacity),
                                        .white.opacity(glassOpacity * 0.3)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius)
                            .stroke(borderColor, lineWidth: borderWidth)
                    )
                    .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
            )
    }
}

#Preview {
    ZStack {
        LinearGradient(colors: [.purple, .blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
            .ignoresSafeArea()

        VStack(spacing: 20) {
            GlassmorphismCard {
                VStack(alignment: .leading, spacing: 8) {
                    Image(systemName: "cloud.sun.fill")
                        .font(.largeTitle)
                    Text("72F - Sunny")
                        .font(.title2.bold())
                    Text("San Francisco, CA")
                        .font(.subheadline)
                }
                .foregroundStyle(.white)
                .frame(width: 200)
            }
        }
    }
}
