import SwiftUI

// MARK: - Shake Effect

/// A view modifier that applies a horizontal shake animation, useful for error feedback.
public struct ShakeEffect: ViewModifier {
    @Binding public var trigger: Bool
    public var shakes: Int
    public var amplitude: CGFloat

    @State private var shakeAmount: CGFloat = 0

    public init(trigger: Binding<Bool>, shakes: Int = 3, amplitude: CGFloat = 10) {
        self._trigger = trigger
        self.shakes = shakes
        self.amplitude = amplitude
    }

    public func body(content: Content) -> some View {
        content
            .modifier(ShakeGeometryEffect(amount: shakeAmount * amplitude, shakes: shakes))
            .onChange(of: trigger) { newValue in
                guard newValue else { return }
                shakeAmount = 0
                withAnimation(.default) {
                    shakeAmount = 1
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    trigger = false
                }
            }
    }
}

private struct ShakePreview: View {
    @State private var shake = false
    var body: some View {
        VStack(spacing: 20) {
            TextField("Email", text: .constant(""))
                .textFieldStyle(.roundedBorder)
                .modifier(ShakeEffect(trigger: $shake))
            Button("Shake") { shake = true }
        }
        .padding()
    }
}

#Preview {
    ShakePreview()
}
