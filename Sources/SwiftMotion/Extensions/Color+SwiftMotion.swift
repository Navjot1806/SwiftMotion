import SwiftUI

extension Color {
    /// A curated palette for particle effects and random color selection.
    public static let motionPalette: [Color] = [
        .red, .orange, .yellow, .green, .blue, .purple, .pink, .cyan, .mint, .indigo
    ]

    /// Returns a random color from the SwiftMotion palette.
    public static func motionRandom() -> Color {
        motionPalette.randomElement() ?? .blue
    }
}
