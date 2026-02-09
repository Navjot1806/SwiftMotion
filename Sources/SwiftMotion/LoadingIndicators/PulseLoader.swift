import SwiftUI

// MARK: - Pulse Loader

/// A loading indicator with expanding concentric rings that fade out.
public struct PulseLoader: View {
    public var color: Color
    public var ringCount: Int
    public var size: CGFloat
    public var duration: Double

    @State private var scales: [CGFloat]
    @State private var opacities: [Double]

    public init(color: Color = .blue, ringCount: Int = 3, size: CGFloat = 50, duration: Double = 1.5) {
        self.color = color
        self.ringCount = ringCount
        self.size = size
        self.duration = duration
        self._scales = State(initialValue: Array(repeating: 0.5, count: ringCount))
        self._opacities = State(initialValue: Array(repeating: 1.0, count: ringCount))
    }

    public var body: some View {
        ZStack {
            ForEach(0..<ringCount, id: \.self) { index in
                Circle()
                    .stroke(color, lineWidth: 2)
                    .frame(width: size, height: size)
                    .scaleEffect(scales[index])
                    .opacity(opacities[index])
            }
        }
        .onAppear {
            for index in 0..<ringCount {
                let delay = Double(index) * (duration / Double(ringCount))
                withAnimation(
                    .easeOut(duration: duration)
                    .repeatForever(autoreverses: false)
                    .delay(delay)
                ) {
                    scales[index] = 2.0
                    opacities[index] = 0
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: 40) {
        PulseLoader()
        PulseLoader(color: .red, ringCount: 4, size: 60, duration: 2.0)
    }
}
