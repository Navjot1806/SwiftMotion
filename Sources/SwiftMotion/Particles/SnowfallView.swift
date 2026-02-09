import SwiftUI

// MARK: - Snowflake

struct Snowflake {
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var speed: CGFloat
    var swayPhase: CGFloat
    var swayAmplitude: CGFloat
    var opacity: Double
}

// MARK: - Snowfall View

/// A continuous snowfall particle effect overlay.
public struct SnowfallView: View {
    public var flakeCount: Int
    public var color: Color
    public var minSize: CGFloat
    public var maxSize: CGFloat
    public var wind: CGFloat

    @State private var flakes: [Snowflake] = []
    @State private var startTime = Date()

    public init(
        flakeCount: Int = 80,
        color: Color = .white,
        minSize: CGFloat = 2,
        maxSize: CGFloat = 6,
        wind: CGFloat = 0
    ) {
        self.flakeCount = flakeCount
        self.color = color
        self.minSize = minSize
        self.maxSize = maxSize
        self.wind = wind
    }

    public var body: some View {
        GeometryReader { geometry in
            TimelineView(.animation(minimumInterval: 1.0 / 60.0)) { timeline in
                Canvas { context, size in
                    let elapsed = timeline.date.timeIntervalSince(startTime)

                    for flake in flakes {
                        let speed = CGFloat(elapsed) * flake.speed * 30
                        let y = (flake.y + speed).truncatingRemainder(dividingBy: size.height)
                        let sway = sin(CGFloat(elapsed) * flake.swayPhase) * flake.swayAmplitude
                        let x = flake.x + sway + wind * CGFloat(elapsed) * 10

                        let wrappedX = ((x.truncatingRemainder(dividingBy: size.width)) + size.width).truncatingRemainder(dividingBy: size.width)

                        context.opacity = flake.opacity
                        let rect = CGRect(
                            x: wrappedX - flake.size / 2,
                            y: y,
                            width: flake.size,
                            height: flake.size
                        )
                        context.fill(Path(ellipseIn: rect), with: .color(color))
                    }
                }
            }
            .onAppear {
                spawnFlakes(in: geometry.size)
            }
        }
        .allowsHitTesting(false)
    }

    private func spawnFlakes(in size: CGSize) {
        flakes = (0..<flakeCount).map { _ in
            Snowflake(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height),
                size: CGFloat.random(in: minSize...maxSize),
                speed: CGFloat.random(in: 1.0...3.0),
                swayPhase: CGFloat.random(in: 0.5...2.0),
                swayAmplitude: CGFloat.random(in: 10...30),
                opacity: Double.random(in: 0.4...1.0)
            )
        }
    }
}

// MARK: - Snowfall Modifier

/// A view modifier that adds snowfall as an overlay.
public struct SnowfallModifier: ViewModifier {
    public var flakeCount: Int

    public init(flakeCount: Int = 80) {
        self.flakeCount = flakeCount
    }

    public func body(content: Content) -> some View {
        content.overlay(SnowfallView(flakeCount: flakeCount))
    }
}

#Preview {
    ZStack {
        LinearGradient(colors: [.blue.opacity(0.8), .indigo], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
        SnowfallView()
    }
}
