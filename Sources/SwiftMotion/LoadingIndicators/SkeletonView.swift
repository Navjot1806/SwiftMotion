import SwiftUI

// MARK: - Skeleton View

/// A skeleton loading placeholder with a shimmer sweep animation.
public struct SkeletonView: View {
    public var baseColor: Color
    public var highlightColor: Color
    public var cornerRadius: CGFloat
    public var lines: Int

    @State private var phase: CGFloat = -1

    public init(baseColor: Color = Color.gray.opacity(0.3), highlightColor: Color = Color.gray.opacity(0.1), cornerRadius: CGFloat = 8, lines: Int = 0) {
        self.baseColor = baseColor
        self.highlightColor = highlightColor
        self.cornerRadius = cornerRadius
        self.lines = lines
    }

    public var body: some View {
        if lines > 0 {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(0..<lines, id: \.self) { index in
                    skeletonLine(widthFraction: index == lines - 1 ? 0.6 : 1.0)
                }
            }
        } else {
            skeletonBlock
        }
    }

    private func skeletonLine(widthFraction: CGFloat) -> some View {
        GeometryReader { geometry in
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(baseColor)
                .frame(width: geometry.size.width * widthFraction, height: geometry.size.height)
                .overlay(shimmerOverlay(width: geometry.size.width))
                .clipped()
        }
        .frame(height: 14)
    }

    private var skeletonBlock: some View {
        GeometryReader { geometry in
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(baseColor)
                .overlay(shimmerOverlay(width: geometry.size.width))
                .clipped()
        }
    }

    private func shimmerOverlay(width: CGFloat) -> some View {
        LinearGradient(
            gradient: Gradient(colors: [
                highlightColor.opacity(0),
                highlightColor,
                highlightColor.opacity(0)
            ]),
            startPoint: .leading,
            endPoint: .trailing
        )
        .frame(width: width * 0.5)
        .offset(x: phase * width)
        .onAppear {
            withAnimation(.linear(duration: 1.5).repeatForever(autoreverses: false)) {
                phase = 1
            }
        }
    }
}

// MARK: - Skeleton Modifier

/// A view modifier that overlays a skeleton placeholder when loading.
public struct SkeletonModifier: ViewModifier {
    public var isLoading: Bool
    public var baseColor: Color

    public init(isLoading: Bool, baseColor: Color = Color.gray.opacity(0.3)) {
        self.isLoading = isLoading
        self.baseColor = baseColor
    }

    public func body(content: Content) -> some View {
        if isLoading {
            content
                .redacted(reason: .placeholder)
                .overlay(
                    SkeletonView(baseColor: baseColor)
                )
        } else {
            content
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        SkeletonView(lines: 3)
            .frame(width: 250)
        SkeletonView()
            .frame(width: 250, height: 150)
    }
    .padding()
}
