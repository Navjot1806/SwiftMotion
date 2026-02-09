import SwiftUI

// MARK: - Bouncing Dots

/// A loading indicator with sequentially bouncing dots.
public struct BouncingDots: View {
    public var count: Int
    public var color: Color
    public var size: CGFloat
    public var spacing: CGFloat
    public var bounceHeight: CGFloat

    @State private var activeIndex: Int = 0

    public init(count: Int = 3, color: Color = .primary, size: CGFloat = 10, spacing: CGFloat = 8, bounceHeight: CGFloat = 10) {
        self.count = count
        self.color = color
        self.size = size
        self.spacing = spacing
        self.bounceHeight = bounceHeight
    }

    public var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .fill(color)
                    .frame(width: size, height: size)
                    .offset(y: activeIndex == index ? -bounceHeight : 0)
            }
        }
        .onAppear {
            animate()
        }
    }

    private func animate() {
        let interval = 0.3
        Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
            withAnimation(.spring(response: 0.3, dampingFraction: 0.4)) {
                activeIndex = (activeIndex + 1) % count
            }
        }
    }
}

#Preview {
    VStack(spacing: 30) {
        BouncingDots()
        BouncingDots(count: 5, color: .blue, size: 12)
    }
}
