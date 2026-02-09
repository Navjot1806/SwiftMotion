import SwiftUI

// MARK: - Liquid Button

/// A button with an organic, undulating blob-shaped background.
public struct LiquidButton: View {
    public var title: String
    public var color: Color
    public var action: () -> Void

    @State private var phase: Double = 0
    @State private var isPressed = false

    public init(_ title: String, color: Color = .blue, action: @escaping () -> Void) {
        self.title = title
        self.color = color
        self.action = action
    }

    public var body: some View {
        TimelineView(.animation) { timeline in
            let time = timeline.date.timeIntervalSinceReferenceDate
            Canvas { context, size in
                let rect = CGRect(origin: .zero, size: size)
                let path = liquidPath(in: rect, time: time, intensity: isPressed ? 0.5 : 0.15)
                context.fill(path, with: .color(color))
            }
            .frame(width: 180, height: 55)
            .overlay(
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
            )
        }
        .scaleEffect(isPressed ? 0.95 : 1.0)
        .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isPressed)
        .onTapGesture {
            isPressed = true
            action()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                isPressed = false
            }
        }
    }

    private func liquidPath(in rect: CGRect, time: Double, intensity: Double) -> Path {
        let width = rect.width
        let height = rect.height
        let segments = 40
        var path = Path()

        // Top edge with wave
        path.move(to: CGPoint(x: 0, y: height * 0.15))
        for i in 0...segments {
            let x = width * CGFloat(i) / CGFloat(segments)
            let normalizedX = CGFloat(i) / CGFloat(segments)
            let wave = sin(normalizedX * .pi * 3 + time * 3) * height * intensity * 0.3
            let y = height * 0.1 + wave
            path.addLine(to: CGPoint(x: x, y: max(0, y)))
        }

        // Right edge with wave
        for i in 0...segments {
            let normalizedY = CGFloat(i) / CGFloat(segments)
            let wave = sin(normalizedY * .pi * 2 + time * 2.5) * width * intensity * 0.15
            let y = normalizedY * height
            path.addLine(to: CGPoint(x: width - width * 0.05 + wave, y: y))
        }

        // Bottom edge with wave
        for i in stride(from: segments, through: 0, by: -1) {
            let x = width * CGFloat(i) / CGFloat(segments)
            let normalizedX = CGFloat(i) / CGFloat(segments)
            let wave = sin(normalizedX * .pi * 3 + time * 2) * height * intensity * 0.3
            let y = height * 0.9 + wave
            path.addLine(to: CGPoint(x: x, y: min(height, y)))
        }

        // Left edge with wave
        for i in stride(from: segments, through: 0, by: -1) {
            let normalizedY = CGFloat(i) / CGFloat(segments)
            let wave = sin(normalizedY * .pi * 2.5 + time * 3) * width * intensity * 0.15
            let y = normalizedY * height
            path.addLine(to: CGPoint(x: width * 0.05 + wave, y: y))
        }

        path.closeSubpath()
        return path
    }
}

#Preview {
    VStack(spacing: 20) {
        LiquidButton("Get Started", color: .purple) { }
        LiquidButton("Continue", color: .blue) { }
    }
}
