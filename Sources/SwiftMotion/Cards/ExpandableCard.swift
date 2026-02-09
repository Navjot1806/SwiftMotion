import SwiftUI

// MARK: - Expandable Card

/// A card that expands to show detail content using matchedGeometryEffect.
public struct ExpandableCard<Summary: View, Detail: View>: View {
    @Binding public var isExpanded: Bool
    public var summary: () -> Summary
    public var detail: () -> Detail
    public var cornerRadius: CGFloat
    public var backgroundColor: Color
    @Namespace private var cardNamespace

    public init(
        isExpanded: Binding<Bool>,
        cornerRadius: CGFloat = 16,
        backgroundColor: Color = .white,
        @ViewBuilder summary: @escaping () -> Summary,
        @ViewBuilder detail: @escaping () -> Detail
    ) {
        self._isExpanded = isExpanded
        self.cornerRadius = cornerRadius
        self.backgroundColor = backgroundColor
        self.summary = summary
        self.detail = detail
    }

    public var body: some View {
        ZStack {
            if !isExpanded {
                compactView
            } else {
                expandedView
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: isExpanded)
    }

    private var compactView: some View {
        summary()
            .padding()
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(backgroundColor)
                    .matchedGeometryEffect(id: "card-bg", in: cardNamespace)
                    .shadow(color: .black.opacity(0.1), radius: 8, y: 4)
            )
            .onTapGesture {
                isExpanded = true
            }
    }

    private var expandedView: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Spacer()
                Button {
                    isExpanded = false
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundStyle(.secondary)
                }
                .padding()
            }

            summary()
                .padding(.horizontal)

            detail()
                .padding()
        }
        .background(
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(backgroundColor)
                .matchedGeometryEffect(id: "card-bg", in: cardNamespace)
                .shadow(color: .black.opacity(0.2), radius: 16, y: 8)
        )
    }
}

private struct ExpandPreview: View {
    @State private var expanded = false
    var body: some View {
        ExpandableCard(isExpanded: $expanded) {
            HStack {
                Image(systemName: "photo.fill")
                    .font(.largeTitle)
                    .foregroundStyle(.blue)
                VStack(alignment: .leading) {
                    Text("Beautiful Photo").font(.headline)
                    Text("Tap to expand").font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
            }
        } detail: {
            Text("This is the expanded detail view with additional information about the photo.")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    ExpandPreview()
}
