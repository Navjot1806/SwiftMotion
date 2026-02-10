import SwiftUI
import SwiftMotion

struct ParticlesDemo: View {
    @State private var showConfetti = false
    @State private var showFireworks = false

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                DemoCard(title: "Confetti") {
                    VStack(spacing: 12) {
                        Button("Celebrate!") { showConfetti = true }
                            .font(.headline)
                            .buttonStyle(AnimatedPressButton(backgroundColor: .purple))
                    }
                    .frame(height: 120)
                    .frame(maxWidth: .infinity)
                    .confetti(trigger: $showConfetti)
                }

                DemoCard(title: "Snowfall") {
                    ZStack {
                        LinearGradient(colors: [.blue.opacity(0.7), .indigo], startPoint: .top, endPoint: .bottom)
                            .frame(height: 200)
                            .cornerRadius(12)
                        SnowfallView(flakeCount: 60, color: .white)
                            .frame(height: 200)
                            .cornerRadius(12)
                            .clipped()
                        Text("Winter Wonderland")
                            .font(.title3.bold())
                            .foregroundStyle(.white)
                    }
                }

                DemoCard(title: "Fireworks") {
                    ZStack {
                        Color.black
                            .frame(height: 200)
                            .cornerRadius(12)
                        VStack {
                            Button("Launch!") { showFireworks = true }
                                .font(.headline)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 10)
                                .background(Color.orange)
                                .cornerRadius(20)
                        }
                        .frame(height: 200)
                        .frame(maxWidth: .infinity)
                        .fireworks(trigger: $showFireworks)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Particles")
    }
}
