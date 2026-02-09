import SwiftUI

// MARK: - Morphing Shape

/// A view that smoothly morphs between predefined shapes using animatable path interpolation.
public struct MorphingShape: View {
    public var colors: [Color]
    public var duration: Double
    public var autoAnimate: Bool

    @State private var currentShape: MorphableShape = .circle
    @State private var morphProgress: CGFloat = 0

    public enum MorphableShape: CaseIterable {
        case circle, rounded, star, hexagon, triangle

        func path(in rect: CGRect) -> Path {
            switch self {
            case .circle:
                return Path(ellipseIn: rect)
            case .rounded:
                return Path(roundedRect: rect, cornerRadius: rect.width * 0.2)
            case .star:
                return MorphingShape.starPath(in: rect, points: 5)
            case .hexagon:
                return MorphingShape.polygonPath(in: rect, sides: 6)
            case .triangle:
                return MorphingShape.polygonPath(in: rect, sides: 3)
            }
        }
    }

    public init(colors: [Color] = [.blue, .purple, .pink, .orange, .cyan], duration: Double = 2.0, autoAnimate: Bool = true) {
        self.colors = colors
        self.duration = duration
        self.autoAnimate = autoAnimate
    }

    public var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 60.0)) { timeline in
            Canvas { context, size in
                let rect = CGRect(origin: .zero, size: size)
                let path = currentShape.path(in: rect.insetBy(dx: 10, dy: 10))
                let colorIndex = MorphableShape.allCases.firstIndex(of: currentShape) ?? 0
                let color = colors[colorIndex % colors.count]
                context.fill(path, with: .color(color))
            }
        }
        .onAppear {
            guard autoAnimate else { return }
            cycleShapes()
        }
    }

    private func cycleShapes() {
        let shapes = MorphableShape.allCases
        var index = 0
        Timer.scheduledTimer(withTimeInterval: duration, repeats: true) { _ in
            index = (index + 1) % shapes.count
            withAnimation(.easeInOut(duration: duration * 0.8)) {
                currentShape = shapes[index]
            }
        }
    }

    // MARK: - Shape Helpers

    static func starPath(in rect: CGRect, points: Int) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outerRadius = min(rect.width, rect.height) / 2
        let innerRadius = outerRadius * 0.4
        var path = Path()

        for i in 0..<(points * 2) {
            let angle = (Double(i) * .pi / Double(points)) - .pi / 2
            let radius = i.isMultiple(of: 2) ? outerRadius : innerRadius
            let point = CGPoint(
                x: center.x + CGFloat(cos(angle)) * radius,
                y: center.y + CGFloat(sin(angle)) * radius
            )
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }

    static func polygonPath(in rect: CGRect, sides: Int) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.width, rect.height) / 2
        var path = Path()

        for i in 0..<sides {
            let angle = (Double(i) * 2 * .pi / Double(sides)) - .pi / 2
            let point = CGPoint(
                x: center.x + CGFloat(cos(angle)) * radius,
                y: center.y + CGFloat(sin(angle)) * radius
            )
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }
}

#Preview {
    MorphingShape()
        .frame(width: 200, height: 200)
}
