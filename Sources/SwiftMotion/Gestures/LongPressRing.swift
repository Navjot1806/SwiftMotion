import SwiftUI

// MARK: - Long Press Ring

/// A view that shows a circular progress ring while the user holds down, triggering an action on completion.
public struct LongPressRing<Content: View>: View {
    public var duration: Double
    public var ringColor: Color
    public var ringWidth: CGFloat
    public var onComplete: () -> Void
    public var content: () -> Content

    @State private var progress: CGFloat = 0
    @State private var isPressed = false
    @State private var timer: Timer?

    public init(
        duration: Double = 1.5,
        ringColor: Color = .blue,
        ringWidth: CGFloat = 3,
        onComplete: @escaping () -> Void,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.duration = duration
        self.ringColor = ringColor
        self.ringWidth = ringWidth
        self.onComplete = onComplete
        self.content = content
    }

    public var body: some View {
        content()
            .overlay(
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(ringColor, style: StrokeStyle(lineWidth: ringWidth, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .padding(-ringWidth)
            )
            .scaleEffect(isPressed ? 0.92 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: isPressed)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { _ in
                        guard !isPressed else { return }
                        isPressed = true
                        startProgress()
                    }
                    .onEnded { _ in
                        isPressed = false
                        cancelProgress()
                    }
            )
    }

    private func startProgress() {
        progress = 0
        let interval = 0.016 // ~60fps
        let increment = CGFloat(interval / duration)
        timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { t in
            if progress >= 1.0 {
                t.invalidate()
                timer = nil
                withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
                    progress = 0
                    isPressed = false
                }
                onComplete()
            } else {
                progress += increment
            }
        }
    }

    private func cancelProgress() {
        timer?.invalidate()
        timer = nil
        withAnimation(.easeOut(duration: 0.2)) {
            progress = 0
        }
    }
}

#Preview {
    LongPressRing(duration: 2.0, ringColor: .red, onComplete: { }) {
        Image(systemName: "heart.fill")
            .font(.system(size: 40))
            .foregroundStyle(.red)
            .padding(15)
    }
}
