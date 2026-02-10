import SwiftUI
import SwiftMotion

struct TransitionsDemo: View {
    @State private var showSlide = false
    @State private var showFlip = false
    @State private var showScale = false
    @State private var showBlur = false
    @State private var showRotate = false
    @State private var showCurtain = false

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                TransitionRow(title: "Slide", isShowing: $showSlide) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 80)
                        .overlay(Text("Slide").foregroundStyle(.white).font(.headline))
                        .transition(.motionSlide(edge: .leading))
                }

                TransitionRow(title: "3D Flip", isShowing: $showFlip) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: [.purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 80)
                        .overlay(Text("Flip").foregroundStyle(.white).font(.headline))
                        .transition(.flip())
                }

                TransitionRow(title: "Scale", isShowing: $showScale) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 80)
                        .overlay(Text("Scale").foregroundStyle(.white).font(.headline))
                        .transition(.motionScale(anchor: .center))
                }

                TransitionRow(title: "Blur", isShowing: $showBlur) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: [.orange, .yellow], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 80)
                        .overlay(Text("Blur").foregroundStyle(.white).font(.headline))
                        .transition(.motionBlur(radius: 20))
                }

                TransitionRow(title: "Rotate", isShowing: $showRotate) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: [.red, .orange], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 80)
                        .overlay(Text("Rotate").foregroundStyle(.white).font(.headline))
                        .transition(.motionRotate(degrees: 180))
                }

                TransitionRow(title: "Curtain", isShowing: $showCurtain) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(LinearGradient(colors: [.indigo, .blue], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(height: 80)
                        .overlay(Text("Curtain").foregroundStyle(.white).font(.headline))
                        .transition(.curtain())
                }
            }
            .padding()
        }
        .navigationTitle("Transitions")
    }
}

struct TransitionRow<Content: View>: View {
    let title: String
    @Binding var isShowing: Bool
    @ViewBuilder var content: () -> Content

    var body: some View {
        DemoCard(title: title) {
            VStack(spacing: 12) {
                if isShowing {
                    content()
                }
                Button(isShowing ? "Hide" : "Show") {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                        isShowing.toggle()
                    }
                }
                .buttonStyle(.bordered)
            }
        }
    }
}
