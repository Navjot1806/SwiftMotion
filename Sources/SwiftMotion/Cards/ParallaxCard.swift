import SwiftUI

// MARK: - Parallax Card

/// A card that tilts in 3D based on drag gestures, with dynamic shadow and optional glare.
public struct ParallaxCard<Content: View>: View {
    public var content: () -> Content
    public var maxRotation: Double
    public var shadowEnabled: Bool
    public var glareEnabled: Bool
    public var cornerRadius: CGFloat

    @State private var dragOffset: CGSize = .zero

    public init(
        maxRotation: Double = 15,
        shadowEnabled: Bool = true,
        glareEnabled: Bool = true,
        cornerRadius: CGFloat = 20,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.maxRotation = maxRotation
        self.shadowEnabled = shadowEnabled
        self.glareEnabled = glareEnabled
        self.cornerRadius = cornerRadius
        self.content = content
    }

    public var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            let normalizedX = dragOffset.width / (width / 2)
            let normalizedY = dragOffset.height / (height / 2)

            content()
                .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
                .rotation3DEffect(
                    .degrees(Double(normalizedY) * -maxRotation),
                    axis: (x: 1, y: 0, z: 0)
                )
                .rotation3DEffect(
                    .degrees(Double(normalizedX) * maxRotation),
                    axis: (x: 0, y: 1, z: 0)
                )
                .overlay(
                    glareEnabled ?
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(Double(max(normalizedX, normalizedY)) * 0.2),
                                    .clear
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    : nil
                )
                .shadow(
                    color: shadowEnabled ? .black.opacity(0.2) : .clear,
                    radius: 10,
                    x: CGFloat(normalizedX) * -10,
                    y: CGFloat(normalizedY) * -10
                )
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            dragOffset = value.translation
                        }
                        .onEnded { _ in
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                                dragOffset = .zero
                            }
                        }
                )
        }
    }
}

#Preview {
    ParallaxCard {
        ZStack {
            LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            VStack {
                Image(systemName: "star.fill")
                    .font(.system(size: 40))
                Text("Parallax Card")
                    .font(.title2.bold())
            }
            .foregroundStyle(.white)
        }
    }
    .frame(width: 280, height: 180)
    .padding(40)
}
