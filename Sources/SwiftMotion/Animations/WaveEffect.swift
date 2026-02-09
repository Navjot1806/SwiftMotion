import SwiftUI

// MARK: - Wave Text

/// A view that animates each character of a string in a wave pattern.
public struct WaveText: View {
    public var text: String
    public var amplitude: CGFloat
    public var speed: Double
    public var font: Font

    @State private var phase: Double = 0

    public init(_ text: String, amplitude: CGFloat = 5, speed: Double = 2.0, font: Font = .body) {
        self.text = text
        self.amplitude = amplitude
        self.speed = speed
        self.font = font
    }

    public var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(text.enumerated()), id: \.offset) { index, character in
                Text(String(character))
                    .font(font)
                    .offset(y: sin(phase + Double(index) * 0.5) * amplitude)
            }
        }
        .onAppear {
            withAnimation(.linear(duration: speed).repeatForever(autoreverses: false)) {
                phase = .pi * 2
            }
        }
    }
}

// MARK: - Wave View Modifier

/// A view modifier that applies a vertical sine-wave oscillation to any view.
public struct WaveEffect: ViewModifier {
    public var amplitude: CGFloat
    public var speed: Double

    @State private var phase: Double = 0

    public init(amplitude: CGFloat = 8, speed: Double = 2.0) {
        self.amplitude = amplitude
        self.speed = speed
    }

    public func body(content: Content) -> some View {
        content
            .offset(y: sin(phase) * amplitude)
            .onAppear {
                withAnimation(.linear(duration: speed).repeatForever(autoreverses: false)) {
                    phase = .pi * 2
                }
            }
    }
}

#Preview {
    VStack(spacing: 40) {
        WaveText("SwiftMotion", amplitude: 8, speed: 1.5, font: .title.bold())
            .foregroundStyle(.blue)

        Image(systemName: "star.fill")
            .font(.largeTitle)
            .foregroundStyle(.yellow)
            .modifier(WaveEffect())
    }
}
