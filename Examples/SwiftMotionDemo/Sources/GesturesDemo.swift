import SwiftUI
import SwiftMotion

struct GesturesDemo: View {
    @State private var longPressComplete = false

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                DemoCard(title: "Draggable Snap-Back") {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 180, height: 100)
                        .overlay(Text("Drag Me").foregroundStyle(.white).font(.headline))
                        .draggableSnapBack()
                }

                DemoCard(title: "Swipe Actions") {
                    VStack(spacing: 1) {
                        Text("Swipe left on items below")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .padding(.bottom, 8)

                        ForEach(["Inbox Message", "Draft Email", "Notification"], id: \.self) { item in
                            HStack {
                                Image(systemName: "envelope.fill")
                                    .foregroundStyle(.blue)
                                Text(item)
                                Spacer()
                            }
                            .padding()
                            .background(Color.white)
                            .motionSwipeActions(trailing: [
                                SwipeAction(title: "Delete", systemImage: "trash", color: .red) { },
                                SwipeAction(title: "Flag", systemImage: "flag", color: .orange) { }
                            ])
                        }
                    }
                }

                DemoCard(title: "Pinch to Zoom") {
                    PinchZoomView {
                        Image(systemName: "photo.artframe")
                            .font(.system(size: 80))
                            .foregroundStyle(.blue)
                    }
                    .frame(height: 150)
                    .clipped()
                }

                DemoCard(title: "Long Press Ring (hold)") {
                    HStack(spacing: 30) {
                        LongPressRing(duration: 2.0, ringColor: .red, onComplete: {
                            longPressComplete = true
                        }) {
                            Image(systemName: "heart.fill")
                                .font(.system(size: 35))
                                .foregroundStyle(.red)
                                .padding(12)
                        }

                        LongPressRing(duration: 1.5, ringColor: .blue, onComplete: { }) {
                            Image(systemName: "hand.thumbsup.fill")
                                .font(.system(size: 35))
                                .foregroundStyle(.blue)
                                .padding(12)
                        }
                    }
                    .overlay(
                        longPressComplete
                        ? Text("Completed!").foregroundStyle(.green).font(.caption).offset(y: 50)
                        : nil
                    )
                }
            }
            .padding()
        }
        .navigationTitle("Gestures")
    }
}
