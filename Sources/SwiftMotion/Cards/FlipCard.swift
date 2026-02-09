import SwiftUI

// MARK: - Flip Card

/// A card that flips in 3D to reveal front and back content.
public struct FlipCard<Front: View, Back: View>: View {
    @Binding public var isFlipped: Bool
    public var front: () -> Front
    public var back: () -> Back
    public var axis: (x: CGFloat, y: CGFloat, z: CGFloat)
    public var duration: Double

    public init(
        isFlipped: Binding<Bool>,
        axis: (x: CGFloat, y: CGFloat, z: CGFloat) = (0, 1, 0),
        duration: Double = 0.6,
        @ViewBuilder front: @escaping () -> Front,
        @ViewBuilder back: @escaping () -> Back
    ) {
        self._isFlipped = isFlipped
        self.axis = axis
        self.duration = duration
        self.front = front
        self.back = back
    }

    public var body: some View {
        ZStack {
            front()
                .rotation3DEffect(.degrees(isFlipped ? 180 : 0), axis: axis, perspective: 0.5)
                .opacity(isFlipped ? 0 : 1)

            back()
                .rotation3DEffect(.degrees(isFlipped ? 0 : -180), axis: axis, perspective: 0.5)
                .opacity(isFlipped ? 1 : 0)
        }
        .animation(.spring(response: duration, dampingFraction: 0.8), value: isFlipped)
        .onTapGesture {
            isFlipped.toggle()
        }
    }
}

private struct FlipPreview: View {
    @State private var flipped = false
    var body: some View {
        FlipCard(isFlipped: $flipped) {
            RoundedRectangle(cornerRadius: 20)
                .fill(.blue)
                .frame(width: 250, height: 160)
                .overlay(Text("Front").font(.title).foregroundStyle(.white))
        } back: {
            RoundedRectangle(cornerRadius: 20)
                .fill(.purple)
                .frame(width: 250, height: 160)
                .overlay(Text("Back").font(.title).foregroundStyle(.white))
        }
    }
}

#Preview {
    FlipPreview()
}
