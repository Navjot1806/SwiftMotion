import SwiftUI

// MARK: - Firework Particle

struct FireworkParticle {
    var position: CGPoint
    var velocity: CGPoint
    var color: Color
    var size: CGFloat
    var life: Double
}

struct FireworkBurst {
    var center: CGPoint
    var particles: [FireworkParticle]
    var createdAt: Date
}

// MARK: - Fireworks View

/// An overlay that displays firework burst effects when triggered.
public struct FireworksView: View {
    @Binding public var trigger: Bool
    public var burstCount: Int
    public var particlesPerBurst: Int
    public var colors: [Color]
    public var duration: Double

    @State private var bursts: [FireworkBurst] = []
    @State private var startTime: Date?

    public init(
        trigger: Binding<Bool>,
        burstCount: Int = 3,
        particlesPerBurst: Int = 30,
        colors: [Color] = [.red, .orange, .yellow, .cyan, .purple, .pink],
        duration: Double = 2.5
    ) {
        self._trigger = trigger
        self.burstCount = burstCount
        self.particlesPerBurst = particlesPerBurst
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
                            bursts = []
                            startTime = nil
                            trigger = false
                        }
                        return
                    }

                    let gravity: CGFloat = 150

                    for burst in bursts {
                        let burstElapsed = CGFloat(timeline.date.timeIntervalSince(burst.createdAt))

                        for particle in burst.particles {
                            let t = burstElapsed
                            let x = particle.position.x + particle.velocity.x * t
                            let y = particle.position.y + particle.velocity.y * t + 0.5 * gravity * t * t
                            let fadeProgress = min(1.0, Double(t) / particle.life)
                            let opacity = max(0, 1.0 - fadeProgress)
                            let currentSize = particle.size * CGFloat(1.0 - fadeProgress * 0.5)

                            guard opacity > 0 else { continue }

                            context.opacity = opacity

                            // Glow effect
                            let glowRect = CGRect(
                                x: x - currentSize * 2,
                                y: y - currentSize * 2,
                                width: currentSize * 4,
                                height: currentSize * 4
                            )
                            context.fill(
                                Path(ellipseIn: glowRect),
                                with: .color(particle.color.opacity(0.3))
                            )

                            // Core particle
                            let rect = CGRect(
                                x: x - currentSize / 2,
                                y: y - currentSize / 2,
                                width: currentSize,
                                height: currentSize
                            )
                            context.fill(Path(ellipseIn: rect), with: .color(particle.color))
                        }
                    }
                }
            }
        }
        .allowsHitTesting(false)
        .onChange(of: trigger) { newValue in
            guard newValue else { return }
            spawnBursts()
        }
    }

    private func spawnBursts() {
        startTime = Date()
        bursts = (0..<burstCount).map { i in
            let delay = Double(i) * 0.3
            let center = CGPoint(
                x: CGFloat.random(in: 80...300),
                y: CGFloat.random(in: 100...400)
            )
            let burstColor = colors.randomElement() ?? .red
            let particles = (0..<particlesPerBurst).map { _ -> FireworkParticle in
                let angle = Double.random(in: 0...(2 * .pi))
                let speed = CGFloat.random(in: 60...180)
                return FireworkParticle(
                    position: center,
                    velocity: CGPoint(
                        x: cos(angle) * speed,
                        y: sin(angle) * speed
                    ),
                    color: [burstColor, colors.randomElement() ?? burstColor].randomElement()!,
                    size: CGFloat.random(in: 2...5),
                    life: Double.random(in: 1.0...2.0)
                )
            }
            return FireworkBurst(
                center: center,
                particles: particles,
                createdAt: Date().addingTimeInterval(delay)
            )
        }
    }
}

// MARK: - Fireworks Modifier

/// A view modifier that adds fireworks as an overlay.
public struct FireworksModifier: ViewModifier {
    @Binding public var trigger: Bool

    public init(trigger: Binding<Bool>) {
        self._trigger = trigger
    }

    public func body(content: Content) -> some View {
        content.overlay(FireworksView(trigger: $trigger))
    }
}

private struct FireworksPreview: View {
    @State private var trigger = false
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack {
                Button("Launch!") { trigger = true }
                    .font(.title)
                    .foregroundStyle(.white)
            }
        }
        .modifier(FireworksModifier(trigger: $trigger))
    }
}

#Preview {
    FireworksPreview()
}
