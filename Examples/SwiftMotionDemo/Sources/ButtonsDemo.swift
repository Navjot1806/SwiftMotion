import SwiftUI
import SwiftMotion

struct ButtonsDemo: View {
    @State private var morphState: MorphingButtonState = .idle

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                DemoCard(title: "Animated Press") {
                    VStack(spacing: 16) {
                        Button("Press Me") { }
                            .buttonStyle(AnimatedPressButton())
                        Button("Danger") { }
                            .buttonStyle(AnimatedPressButton(backgroundColor: .red, cornerRadius: 25))
                    }
                }

                DemoCard(title: "Morphing Progress") {
                    VStack(spacing: 16) {
                        MorphingProgressButton(state: $morphState, title: "Upload") {
                            morphState = .loading(progress: 0)
                            simulateProgress()
                        }
                        Button("Reset") { morphState = .idle }
                            .buttonStyle(.bordered)
                    }
                }

                DemoCard(title: "Liquid Button") {
                    VStack(spacing: 16) {
                        LiquidButton("Get Started", color: .purple) { }
                        LiquidButton("Continue", color: .blue) { }
                    }
                }

                DemoCard(title: "Neumorphic Button") {
                    VStack(spacing: 16) {
                        Button(action: {}) {
                            Label("Neumorphic", systemImage: "hand.tap.fill")
                                .font(.headline)
                        }
                        .buttonStyle(NeumorphicButton())

                        Button(action: {}) {
                            Image(systemName: "heart.fill")
                                .font(.title)
                                .foregroundStyle(.red)
                        }
                        .buttonStyle(NeumorphicButton(cornerRadius: 30))
                    }
                    .padding()
                    .background(Color(red: 0.95, green: 0.95, blue: 0.97))
                    .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationTitle("Buttons")
    }

    private func simulateProgress() {
        var progress = 0.0
        Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { timer in
            progress += 0.02
            if progress >= 1.0 {
                timer.invalidate()
                morphState = .success
            } else {
                morphState = .loading(progress: progress)
            }
        }
    }
}
