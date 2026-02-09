import SwiftUI

// MARK: - Circular Spinner

/// A rotating arc spinner loading indicator.
public struct CircularSpinner: View {
    public var lineWidth: CGFloat
    public var color: Color
    public var size: CGFloat
    public var speed: Double

    @State private var isRotating = false
    @State private var trimEnd: CGFloat = 0.6

    public init(lineWidth: CGFloat = 3, color: Color = .blue, size: CGFloat = 40, speed: Double = 1.0) {
        self.lineWidth = lineWidth
        self.color = color
        self.size = size
        self.speed = speed
    }

    public var body: some View {
        Circle()
            .trim(from: 0, to: trimEnd)
            .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
            .frame(width: size, height: size)
            .rotationEffect(.degrees(isRotating ? 360 : 0))
            .onAppear {
                withAnimation(.linear(duration: speed).repeatForever(autoreverses: false)) {
                    isRotating = true
                }
                withAnimation(.easeInOut(duration: speed * 0.8).repeatForever(autoreverses: true)) {
                    trimEnd = 0.2
                }
            }
    }
}

#Preview {
    VStack(spacing: 30) {
        CircularSpinner()
        CircularSpinner(lineWidth: 5, color: .red, size: 60, speed: 0.8)
    }
}
