import SwiftUI

// MARK: - Confetti Shape

/// The shape of a confetti particle.
public enum ConfettiShape: CaseIterable, Sendable {
    case rectangle, circle, triangle
}

// MARK: - Confetti Particle

struct ConfettiParticle {
    var position: CGPoint
    var velocity: CGPoint
    var rotation: Double
    var angularVelocity: Double
    var color: Color
    var shape: ConfettiShape
    var scale: CGFloat
    var opacity: Double
}

// MARK: - Confetti View

/// An overlay view that bursts confetti particles when triggered.
public struct ConfettiView: View {
    @Binding public var trigger: Bool
    public var particleCount: Int
    public var colors: [Color]
    public var duration: Double

    @State private var particles: [ConfettiParticle] = []
    @State private var startTime: Date?
    @State private var viewSize: CGSize = CGSize(width: 300, height: 600)

    public init(
        trigger: Binding<Bool>,
        particleCount: Int = 50,
        colors: [Color] = [.red, .blue, .green, .yellow, .purple, .orange, .pink, .cyan],
        duration: Double = 3.0
    ) {
        self._trigger = trigger
        self.particleCount = particleCount
        self.colors = colors
        self.duration = duration
    }

    public var body: some View {
        GeometryReader { geometry in
            TimelineView(.animation(minimumInterval: 1.0 / 60.0)) { timeline in
                Canvas { context, size in
                    guard let start = startTime else { return }
                    let elapsed = timeline.date.timeIntervalSince(start)
                    guard elapsed < duration else {
                        DispatchQueue.main.async {
                            particles = []
                            startTime = nil
                            trigger = false
                        }
                        return
                    }

                    let gravity: CGFloat = 400
                    let drag: CGFloat = 0.98

                    for particle in particles {
                        let t = CGFloat(elapsed)
                        let x = particle.position.x + particle.velocity.x * t * drag
                        let y = particle.position.y + particle.velocity.y * t + 0.5 * gravity * t * t
                        let rotation = particle.rotation + particle.angularVelocity * elapsed
                        let opacity = max(0, 1.0 - elapsed / duration)

                        context.opacity = opacity * particle.opacity
                        context.translateBy(x: x, y: y)
                        context.rotate(by: .degrees(rotation))

                        let rect = CGRect(x: -4 * particle.scale, y: -3 * particle.scale, width: 8 * particle.scale, height: 6 * particle.scale)

                        switch particle.shape {
                        case .rectangle:
                            context.fill(Path(rect), with: .color(particle.color))
                        case .circle:
                            context.fill(Path(ellipseIn: rect), with: .color(particle.color))
                        case .triangle:
                            var triangle = Path()
                            triangle.move(to: CGPoint(x: rect.midX, y: rect.minY))
                            triangle.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
                            triangle.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
                            triangle.closeSubpath()
                            context.fill(triangle, with: .color(particle.color))
                        }

                        context.rotate(by: .degrees(-rotation))
                        context.translateBy(x: -x, y: -y)
                    }
                }
            }
            .onAppear { viewSize = geometry.size }
        }
        .allowsHitTesting(false)
        .onChange(of: trigger) { newValue in
            guard newValue else { return }
            spawnParticles()
        }
    }

    private func spawnParticles() {
        particles = (0..<particleCount).map { _ in
            ConfettiParticle(
                position: CGPoint(x: viewSize.width / 2, y: -20),
                velocity: CGPoint(
                    x: CGFloat.random(in: -200...200),
                    y: CGFloat.random(in: -400 ... -100)
                ),
                rotation: Double.random(in: 0...360),
                angularVelocity: Double.random(in: -360...360),
                color: colors.randomElement() ?? .blue,
                shape: ConfettiShape.allCases.randomElement() ?? .rectangle,
                scale: CGFloat.random(in: 0.6...1.4),
                opacity: Double.random(in: 0.7...1.0)
            )
        }
        startTime = Date()
    }
}

// MARK: - Confetti Modifier

/// A view modifier that adds confetti as an overlay.
public struct ConfettiModifier: ViewModifier {
    @Binding public var trigger: Bool
    public var particleCount: Int

    public init(trigger: Binding<Bool>, particleCount: Int = 50) {
        self._trigger = trigger
        self.particleCount = particleCount
    }

    public func body(content: Content) -> some View {
        content.overlay(ConfettiView(trigger: $trigger, particleCount: particleCount))
    }
}

private struct ConfettiPreview: View {
    @State private var trigger = false
    var body: some View {
        VStack {
            Button("Celebrate!") { trigger = true }
                .font(.title)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .modifier(ConfettiModifier(trigger: $trigger))
    }
}

#Preview {
    ConfettiPreview()
}
