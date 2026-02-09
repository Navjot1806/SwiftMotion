import SwiftUI

extension Animation {
    /// A bouncy spring animation.
    public static let motionBouncy = Animation.spring(response: 0.4, dampingFraction: 0.5)

    /// A smooth spring animation with moderate damping.
    public static let motionSmooth = Animation.spring(response: 0.5, dampingFraction: 0.8)

    /// A snappy spring animation with quick response.
    public static let motionSnappy = Animation.spring(response: 0.3, dampingFraction: 0.7)

    /// A gentle ease-in-out animation.
    public static let motionGentle = Animation.easeInOut(duration: 0.6)

    /// A quick ease-out animation.
    public static let motionQuick = Animation.easeOut(duration: 0.2)

    /// A configurable spring animation with SwiftMotion defaults.
    public static func motionSpring(response: Double = 0.5, damping: Double = 0.7) -> Animation {
        .spring(response: response, dampingFraction: damping)
    }
}
