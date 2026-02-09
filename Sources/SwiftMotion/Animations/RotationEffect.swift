import SwiftUI

// MARK: - Continuous Rotation

/// A view modifier that continuously rotates a view.
public struct ContinuousRotation: ViewModifier {
    public var duration: Double
    public var anchor: UnitPoint

    @State private var isRotating = false

    public init(duration: Double = 2.0, anchor: UnitPoint = .center) {
        self.duration = duration
        self.anchor = anchor
    }

    public func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(isRotating ? 360 : 0), anchor: anchor)
            .onAppear {
                withAnimation(.linear(duration: duration).repeatForever(autoreverses: false)) {
                    isRotating = true
                }
            }
    }
}

// MARK: - Rotate On Tap

/// A view modifier that rotates a view by a specified amount when triggered.
public struct RotateOnTrigger: ViewModifier {
    @Binding public var trigger: Bool
    public var degrees: Double
    public var anchor: UnitPoint

    @State private var currentRotation: Double = 0

    public init(trigger: Binding<Bool>, degrees: Double = 360, anchor: UnitPoint = .center) {
        self._trigger = trigger
        self.degrees = degrees
        self.anchor = anchor
    }

    public func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(currentRotation), anchor: anchor)
            .onChange(of: trigger) { newValue in
                guard newValue else { return }
                withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                    currentRotation += degrees
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    trigger = false
                }
            }
    }
}

#Preview {
    VStack(spacing: 40) {
        Image(systemName: "gear")
            .font(.system(size: 50))
            .modifier(ContinuousRotation(duration: 3.0))

        Image(systemName: "arrow.clockwise")
            .font(.system(size: 50))
            .modifier(ContinuousRotation(duration: 1.0))
    }
}
