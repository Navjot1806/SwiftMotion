import SwiftUI

// MARK: - Animated Bars

/// An audio-visualizer style loading indicator with animated bars.
public struct AnimatedBars: View {
    public var barCount: Int
    public var color: Color
    public var maxHeight: CGFloat
    public var barWidth: CGFloat
    public var spacing: CGFloat

    @State private var animating = false

    public init(barCount: Int = 5, color: Color = .blue, maxHeight: CGFloat = 30, barWidth: CGFloat = 4, spacing: CGFloat = 3) {
        self.barCount = barCount
        self.color = color
        self.maxHeight = maxHeight
        self.barWidth = barWidth
        self.spacing = spacing
    }

    public var body: some View {
        HStack(alignment: .center, spacing: spacing) {
            ForEach(0..<barCount, id: \.self) { index in
                RoundedRectangle(cornerRadius: barWidth / 2)
                    .fill(color)
                    .frame(width: barWidth, height: animating ? maxHeight : maxHeight * 0.3)
                    .animation(
                        .easeInOut(duration: 0.5)
                        .repeatForever(autoreverses: true)
                        .delay(Double(index) * 0.1),
                        value: animating
                    )
            }
        }
        .frame(height: maxHeight)
        .onAppear { animating = true }
    }
}

#Preview {
    VStack(spacing: 30) {
        AnimatedBars()
        AnimatedBars(barCount: 7, color: .purple, maxHeight: 40, barWidth: 5)
    }
}
