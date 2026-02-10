import SwiftUI
import SwiftMotion

struct LoadingDemo: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                DemoCard(title: "Circular Spinner") {
                    HStack(spacing: 30) {
                        CircularSpinner(lineWidth: 3, color: .blue, size: 40)
                        CircularSpinner(lineWidth: 4, color: .red, size: 50, speed: 0.8)
                        CircularSpinner(lineWidth: 3, color: .purple, size: 35, speed: 1.2)
                    }
                }

                DemoCard(title: "Bouncing Dots") {
                    VStack(spacing: 16) {
                        BouncingDots(count: 3, color: .blue, size: 12)
                        BouncingDots(count: 5, color: .purple, size: 8, spacing: 6)
                    }
                }

                DemoCard(title: "Animated Bars") {
                    HStack(spacing: 40) {
                        AnimatedBars(barCount: 5, color: .blue)
                        AnimatedBars(barCount: 4, color: .purple, maxHeight: 35, barWidth: 5)
                    }
                }

                DemoCard(title: "Pulse Loader") {
                    HStack(spacing: 50) {
                        PulseLoader(color: .blue)
                        PulseLoader(color: .red, ringCount: 4, size: 40)
                    }
                }

                DemoCard(title: "Skeleton View") {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            SkeletonView(cornerRadius: 25)
                                .frame(width: 50, height: 50)
                            VStack(alignment: .leading, spacing: 6) {
                                SkeletonView()
                                    .frame(width: 120, height: 14)
                                SkeletonView()
                                    .frame(width: 80, height: 12)
                            }
                        }
                        SkeletonView(lines: 3)
                            .frame(width: 250)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Loading")
    }
}
