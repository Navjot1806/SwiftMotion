import SwiftUI
import SwiftMotion

struct CardsDemo: View {
    @State private var isFlipped = false
    @State private var isExpanded = false

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                DemoCard(title: "Flip Card (tap card)") {
                    FlipCard(isFlipped: $isFlipped) {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 220, height: 140)
                            .overlay(
                                VStack {
                                    Image(systemName: "creditcard.fill")
                                        .font(.largeTitle)
                                    Text("Front Side")
                                        .font(.headline)
                                }
                                .foregroundStyle(.white)
                            )
                    } back: {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(LinearGradient(colors: [.purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .frame(width: 220, height: 140)
                            .overlay(
                                VStack {
                                    Image(systemName: "qrcode")
                                        .font(.largeTitle)
                                    Text("Back Side")
                                        .font(.headline)
                                }
                                .foregroundStyle(.white)
                            )
                    }
                }

                DemoCard(title: "Parallax Card (drag)") {
                    ParallaxCard(maxRotation: 20) {
                        ZStack {
                            LinearGradient(colors: [.orange, .red], startPoint: .topLeading, endPoint: .bottomTrailing)
                            VStack(spacing: 8) {
                                Image(systemName: "star.fill")
                                    .font(.system(size: 30))
                                Text("Tilt Me")
                                    .font(.title3.bold())
                            }
                            .foregroundStyle(.white)
                        }
                    }
                    .frame(width: 240, height: 150)
                }

                DemoCard(title: "Expandable Card") {
                    ExpandableCard(isExpanded: $isExpanded) {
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
                        Text("This is the expanded detail view with additional information about the content. It smoothly animates using matchedGeometryEffect.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(.horizontal, 4)
                }

                DemoCard(title: "Glassmorphism Card") {
                    ZStack {
                        LinearGradient(colors: [.purple, .blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing)
                            .frame(height: 200)
                            .cornerRadius(16)

                        GlassmorphismCard {
                            VStack(alignment: .leading, spacing: 8) {
                                Image(systemName: "cloud.sun.fill")
                                    .font(.largeTitle)
                                Text("72\u{00B0}F - Sunny")
                                    .font(.title3.bold())
                                Text("San Francisco, CA")
                                    .font(.subheadline)
                            }
                            .foregroundStyle(.white)
                            .frame(width: 180)
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Cards")
    }
}
