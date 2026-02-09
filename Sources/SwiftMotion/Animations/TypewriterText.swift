import SwiftUI

// MARK: - Typewriter Text

/// A view that reveals text character by character with an optional blinking cursor.
public struct TypewriterText: View {
    public var text: String
    public var speed: Double
    public var cursor: String
    public var showCursor: Bool
    public var onComplete: (() -> Void)?

    @State private var displayedCount: Int = 0
    @State private var cursorVisible: Bool = true
    @State private var timer: Timer?

    public init(_ text: String, speed: Double = 0.05, cursor: String = "|", showCursor: Bool = true, onComplete: (() -> Void)? = nil) {
        self.text = text
        self.speed = speed
        self.cursor = cursor
        self.showCursor = showCursor
        self.onComplete = onComplete
    }

    public var body: some View {
        HStack(spacing: 0) {
            Text(String(text.prefix(displayedCount)))
            if showCursor {
                Text(cursor)
                    .opacity(cursorVisible ? 1 : 0)
            }
        }
        .onAppear {
            startTyping()
            if showCursor {
                withAnimation(.easeInOut(duration: 0.5).repeatForever(autoreverses: true)) {
                    cursorVisible.toggle()
                }
            }
        }
        .onDisappear {
            timer?.invalidate()
        }
    }

    private func startTyping() {
        displayedCount = 0
        timer = Timer.scheduledTimer(withTimeInterval: speed, repeats: true) { t in
            if displayedCount < text.count {
                displayedCount += 1
            } else {
                t.invalidate()
                onComplete?()
            }
        }
    }
}

#Preview {
    TypewriterText("Hello, SwiftUI World!", speed: 0.08)
        .font(.title)
        .padding()
}
