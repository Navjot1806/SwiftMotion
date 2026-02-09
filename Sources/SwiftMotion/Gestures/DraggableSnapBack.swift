import SwiftUI

// MARK: - Draggable Snap Back

/// A view modifier that allows dragging a view and snaps it back to its original position on release.
public struct DraggableSnapBack: ViewModifier {
    public var axes: Axis.Set
    public var springResponse: Double
    public var springDamping: Double
    public var rotationEnabled: Bool
    public var maxRotation: Double
    public var onDrag: ((CGSize) -> Void)?

    @State private var offset: CGSize = .zero
    @GestureState private var dragState: CGSize = .zero

    public init(
        axes: Axis.Set = [.horizontal, .vertical],
        springResponse: Double = 0.4,
        springDamping: Double = 0.6,
        rotationEnabled: Bool = true,
        maxRotation: Double = 10,
        onDrag: ((CGSize) -> Void)? = nil
    ) {
        self.axes = axes
        self.springResponse = springResponse
        self.springDamping = springDamping
        self.rotationEnabled = rotationEnabled
        self.maxRotation = maxRotation
        self.onDrag = onDrag
    }

    public func body(content: Content) -> some View {
        let currentOffset = CGSize(
            width: axes.contains(.horizontal) ? dragState.width : 0,
            height: axes.contains(.vertical) ? dragState.height : 0
        )

        content
            .offset(currentOffset)
            .rotationEffect(
                rotationEnabled
                ? .degrees(Double(currentOffset.width / 20) * (maxRotation / 10))
                : .zero
            )
            .gesture(
                DragGesture()
                    .updating($dragState) { value, state, _ in
                        state = value.translation
                        onDrag?(value.translation)
                    }
                    .onEnded { _ in
                        withAnimation(.spring(response: springResponse, dampingFraction: springDamping)) {
                            offset = .zero
                        }
                    }
            )
    }
}

#Preview {
    VStack {
        RoundedRectangle(cornerRadius: 20)
            .fill(
                LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .frame(width: 200, height: 120)
            .overlay(Text("Drag Me").foregroundStyle(.white).font(.headline))
            .modifier(DraggableSnapBack())
    }
}
