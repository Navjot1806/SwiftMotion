import SwiftUI

// MARK: - Pinch Zoom View

/// A container view that enables pinch-to-zoom and drag-to-pan on its content.
public struct PinchZoomView<Content: View>: View {
    public var content: () -> Content
    public var minScale: CGFloat
    public var maxScale: CGFloat
    public var doubleTapScale: CGFloat

    @State private var currentScale: CGFloat = 1.0
    @State private var offset: CGSize = .zero
    @GestureState private var gestureScale: CGFloat = 1.0
    @GestureState private var dragOffset: CGSize = .zero

    public init(
        minScale: CGFloat = 1.0,
        maxScale: CGFloat = 5.0,
        doubleTapScale: CGFloat = 2.0,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.minScale = minScale
        self.maxScale = maxScale
        self.doubleTapScale = doubleTapScale
        self.content = content
    }

    public var body: some View {
        let scale = min(max(currentScale * gestureScale, minScale), maxScale)

        content()
            .scaleEffect(scale)
            .offset(
                x: offset.width + dragOffset.width,
                y: offset.height + dragOffset.height
            )
            .gesture(
                MagnificationGesture()
                    .updating($gestureScale) { value, state, _ in
                        state = value
                    }
                    .onEnded { value in
                        currentScale = min(max(currentScale * value, minScale), maxScale)
                    }
            )
            .simultaneousGesture(
                DragGesture()
                    .updating($dragOffset) { value, state, _ in
                        guard currentScale > 1.0 else { return }
                        state = value.translation
                    }
                    .onEnded { value in
                        guard currentScale > 1.0 else { return }
                        offset = CGSize(
                            width: offset.width + value.translation.width,
                            height: offset.height + value.translation.height
                        )
                    }
            )
            .onTapGesture(count: 2) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                    if currentScale > 1.0 {
                        currentScale = 1.0
                        offset = .zero
                    } else {
                        currentScale = doubleTapScale
                    }
                }
            }
    }
}

#Preview {
    PinchZoomView {
        Image(systemName: "photo.artframe")
            .font(.system(size: 200))
            .foregroundStyle(.blue)
    }
}
