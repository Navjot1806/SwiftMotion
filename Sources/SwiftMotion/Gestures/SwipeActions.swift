import SwiftUI

// MARK: - Swipe Action Model

/// Defines an action revealed by swiping.
public struct SwipeAction {
    public var title: String
    public var systemImage: String
    public var color: Color
    public var action: () -> Void

    public init(title: String, systemImage: String, color: Color, action: @escaping () -> Void) {
        self.title = title
        self.systemImage = systemImage
        self.color = color
        self.action = action
    }
}

// MARK: - Swipe Actions Modifier

/// A view modifier that reveals action buttons on horizontal swipe.
public struct SwipeActionsModifier: ViewModifier {
    public var leading: [SwipeAction]
    public var trailing: [SwipeAction]
    public var threshold: CGFloat

    @State private var offset: CGFloat = 0
    @GestureState private var dragOffset: CGFloat = 0

    public init(leading: [SwipeAction] = [], trailing: [SwipeAction] = [], threshold: CGFloat = 80) {
        self.leading = leading
        self.trailing = trailing
        self.threshold = threshold
    }

    public func body(content: Content) -> some View {
        ZStack {
            // Trailing actions (revealed on left swipe)
            HStack(spacing: 0) {
                Spacer()
                ForEach(trailing.indices, id: \.self) { index in
                    actionButton(trailing[index])
                }
            }

            // Leading actions (revealed on right swipe)
            HStack(spacing: 0) {
                ForEach(leading.indices, id: \.self) { index in
                    actionButton(leading[index])
                }
                Spacer()
            }

            // Main content
            content
                .offset(x: offset + dragOffset)
                .gesture(
                    DragGesture()
                        .updating($dragOffset) { value, state, _ in
                            let total = offset + value.translation.width
                            // Only allow swipe in directions with actions
                            if total > 0 && leading.isEmpty { return }
                            if total < 0 && trailing.isEmpty { return }
                            state = value.translation.width
                        }
                        .onEnded { value in
                            let total = offset + value.translation.width
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                if total > threshold && !leading.isEmpty {
                                    offset = threshold
                                } else if total < -threshold && !trailing.isEmpty {
                                    offset = -threshold
                                } else {
                                    offset = 0
                                }
                            }
                        }
                )
        }
        .clipped()
    }

    private func actionButton(_ action: SwipeAction) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                offset = 0
            }
            action.action()
        } label: {
            VStack(spacing: 4) {
                Image(systemName: action.systemImage)
                    .font(.title3)
                Text(action.title)
                    .font(.caption2)
            }
            .foregroundStyle(.white)
            .frame(width: threshold)
            .frame(maxHeight: .infinity)
            .background(action.color)
        }
    }
}

#Preview {
    List {
        Text("Swipe me left")
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color.white)
            .modifier(SwipeActionsModifier(
                trailing: [
                    SwipeAction(title: "Delete", systemImage: "trash", color: .red) { },
                    SwipeAction(title: "Flag", systemImage: "flag", color: .orange) { }
                ]
            ))
    }
}
