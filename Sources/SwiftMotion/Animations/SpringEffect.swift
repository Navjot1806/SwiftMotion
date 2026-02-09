import SwiftUI

// MARK: - Spring Effect

/// A view modifier that applies a spring-based scale animation when triggered.
public struct SpringEffect: ViewModifier {
    @Binding public var trigger: Bool
    public var scale: CGFloat
    public var response: Double
    public var dampingFraction: Double

    @State private var isAnimating = false

    public init(trigger: Binding<Bool>, scale: CGFloat = 1.2, response: Double = 0.4, dampingFraction: Double = 0.5) {
        self._trigger = trigger
        self.scale = scale
        self.response = response
        self.dampingFraction = dampingFraction
    }

    public func body(content: Content) -> some View {
        content
            .scaleEffect(isAnimating ? scale : 1.0)
            .onChange(of: trigger) { newValue in
                guard newValue else { return }
                withAnimation(.spring(response: response, dampingFraction: dampingFraction)) {
                    isAnimating = true
                }
                withAnimation(.spring(response: response, dampingFraction: dampingFraction).delay(0.15)) {
                    isAnimating = false
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + response + 0.3) {
                    trigger = false
                }
            }
    }
}

private struct SpringPreview: View {
    @State private var trigger = false
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "star.fill")
                .font(.system(size: 60))
                .foregroundStyle(.yellow)
                .modifier(SpringEffect(trigger: $trigger))
            Button("Spring!") { trigger = true }
        }
    }
}

#Preview {
    SpringPreview()
}
