import SwiftUI
import SwiftMotion

struct AnimationsDemo: View {
    @State private var shakeIt = false
    @State private var bounceIt = false
    @State private var springIt = false

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Pulse
                DemoCard(title: "Pulse Effect") {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 50))
                        .foregroundStyle(.red)
                        .pulseEffect()
                }

                // Shake
                DemoCard(title: "Shake Effect") {
                    VStack(spacing: 12) {
                        Text("Invalid Input")
                            .font(.headline)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 10)
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(8)
                            .shakeEffect(trigger: $shakeIt)
                        Button("Shake") { shakeIt = true }
                            .buttonStyle(.bordered)
                    }
                }

                // Bounce
                DemoCard(title: "Bounce Effect") {
                    VStack(spacing: 12) {
                        Image(systemName: "basketball.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.orange)
                            .bounceEffect(trigger: $bounceIt)
                        Button("Bounce") { bounceIt = true }
                            .buttonStyle(.bordered)
                    }
                }

                // Rotation
                DemoCard(title: "Continuous Rotation") {
                    HStack(spacing: 30) {
                        Image(systemName: "gear")
                            .font(.system(size: 40))
                            .foregroundStyle(.gray)
                            .continuousRotation(duration: 3)

                        Image(systemName: "sun.max.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.yellow)
                            .continuousRotation(duration: 5)
                    }
                }

                // Shimmer
                DemoCard(title: "Shimmer Effect") {
                    VStack(spacing: 8) {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 16)
                            .shimmer()
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 16)
                            .shimmer()
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 180, height: 16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .shimmer()
                    }
                    .padding(.horizontal)
                }

                // Typewriter
                DemoCard(title: "Typewriter Text") {
                    TypewriterText("Welcome to SwiftMotion!", speed: 0.07)
                        .font(.title3.bold())
                }

                // Wave
                DemoCard(title: "Wave Text") {
                    WaveText("SwiftMotion", amplitude: 6, speed: 1.5, font: .title2.bold())
                        .foregroundStyle(.blue)
                }

                // Floating
                DemoCard(title: "Floating Effect") {
                    HStack(spacing: 20) {
                        Image(systemName: "cloud.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.blue.opacity(0.6))
                            .floatingEffect(yOffset: 8, duration: 2.5)

                        Image(systemName: "cloud.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(.blue.opacity(0.4))
                            .floatingEffect(yOffset: 6, duration: 3.0)

                        Image(systemName: "cloud.fill")
                            .font(.system(size: 35))
                            .foregroundStyle(.blue.opacity(0.5))
                            .floatingEffect(yOffset: 10, duration: 2.0)
                    }
                }

                // Spring
                DemoCard(title: "Spring Effect") {
                    VStack(spacing: 12) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(.yellow)
                            .springEffect(trigger: $springIt)
                        Button("Spring!") { springIt = true }
                            .buttonStyle(.bordered)
                    }
                }

                // Morphing Shape
                DemoCard(title: "Morphing Shape") {
                    MorphingShape(colors: [.blue, .purple, .pink, .orange, .cyan])
                        .frame(width: 100, height: 100)
                }
            }
            .padding()
        }
        .navigationTitle("Animations")
    }
}
