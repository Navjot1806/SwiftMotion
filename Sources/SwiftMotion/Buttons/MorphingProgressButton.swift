import SwiftUI

// MARK: - Morphing Button State

/// The state of a morphing progress button.
public enum MorphingButtonState: Equatable {
    case idle
    case loading(progress: Double)
    case success
    case failure
}

// MARK: - Morphing Progress Button

/// A button that morphs into a progress indicator and shows success/failure states.
public struct MorphingProgressButton: View {
    @Binding public var state: MorphingButtonState
    public var title: String
    public var backgroundColor: Color
    public var successColor: Color
    public var failureColor: Color
    public var action: () -> Void

    @State private var width: CGFloat = 200

    public init(
        state: Binding<MorphingButtonState>,
        title: String = "Submit",
        backgroundColor: Color = .blue,
        successColor: Color = .green,
        failureColor: Color = .red,
        action: @escaping () -> Void
    ) {
        self._state = state
        self.title = title
        self.backgroundColor = backgroundColor
        self.successColor = successColor
        self.failureColor = failureColor
        self.action = action
    }

    public var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(currentColor)
                .frame(width: currentWidth, height: 50)
                .shadow(color: currentColor.opacity(0.3), radius: 5, y: 3)

            switch state {
            case .idle:
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .transition(.opacity)

            case .loading(let progress):
                ZStack {
                    Circle()
                        .stroke(Color.white.opacity(0.3), lineWidth: 3)
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(Color.white, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                }
                .frame(width: 30, height: 30)
                .transition(.opacity)

            case .success:
                Image(systemName: "checkmark")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .transition(.scale.combined(with: .opacity))

            case .failure:
                Image(systemName: "xmark")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: state)
        .onTapGesture {
            guard state == .idle else { return }
            action()
        }
    }

    private var currentWidth: CGFloat {
        switch state {
        case .idle: return 200
        case .loading: return 50
        case .success, .failure: return 50
        }
    }

    private var cornerRadius: CGFloat {
        state == .idle ? 12 : 25
    }

    private var currentColor: Color {
        switch state {
        case .idle, .loading: return backgroundColor
        case .success: return successColor
        case .failure: return failureColor
        }
    }
}

private struct MorphingPreview: View {
    @State private var buttonState: MorphingButtonState = .idle
    var body: some View {
        VStack(spacing: 40) {
            MorphingProgressButton(state: $buttonState, title: "Upload") {
                buttonState = .loading(progress: 0)
                simulateProgress()
            }
            Button("Reset") { buttonState = .idle }
        }
    }
    private func simulateProgress() {
        var progress = 0.0
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { timer in
            progress += 0.02
            if progress >= 1.0 {
                timer.invalidate()
                buttonState = .success
            } else {
                buttonState = .loading(progress: progress)
            }
        }
    }
}

#Preview {
    MorphingPreview()
}
