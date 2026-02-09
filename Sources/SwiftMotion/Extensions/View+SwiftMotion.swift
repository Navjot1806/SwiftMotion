import SwiftUI

extension View {

    // MARK: - Animations

    /// Adds a continuous pulsing scale and opacity animation.
    public func pulseEffect(minScale: CGFloat = 0.95, maxScale: CGFloat = 1.05, duration: Double = 1.0) -> some View {
        modifier(PulseEffect(minScale: minScale, maxScale: maxScale, duration: duration))
    }

    /// Adds a horizontal shake animation triggered by a boolean.
    public func shakeEffect(trigger: Binding<Bool>, shakes: Int = 3, amplitude: CGFloat = 10) -> some View {
        modifier(ShakeEffect(trigger: trigger, shakes: shakes, amplitude: amplitude))
    }

    /// Adds a vertical bounce animation triggered by a boolean.
    public func bounceEffect(trigger: Binding<Bool>, height: CGFloat = 20) -> some View {
        modifier(BounceEffect(trigger: trigger, height: height))
    }

    /// Adds a continuous rotation animation.
    public func continuousRotation(duration: Double = 2.0, anchor: UnitPoint = .center) -> some View {
        modifier(ContinuousRotation(duration: duration, anchor: anchor))
    }

    /// Adds a shimmering light sweep animation.
    public func shimmer(color: Color = .white, duration: Double = 1.5) -> some View {
        modifier(ShimmerEffect(color: color, duration: duration))
    }

    /// Adds a gentle floating animation.
    public func floatingEffect(yOffset: CGFloat = 10, duration: Double = 3.0) -> some View {
        modifier(FloatingEffect(yOffset: yOffset, duration: duration))
    }

    /// Adds a spring-based scale animation triggered by a boolean.
    public func springEffect(trigger: Binding<Bool>, scale: CGFloat = 1.2) -> some View {
        modifier(SpringEffect(trigger: trigger, scale: scale))
    }

    /// Adds a vertical wave oscillation.
    public func waveEffect(amplitude: CGFloat = 8, speed: Double = 2.0) -> some View {
        modifier(WaveEffect(amplitude: amplitude, speed: speed))
    }

    // MARK: - Gestures

    /// Makes the view draggable with spring snap-back on release.
    public func draggableSnapBack(axes: Axis.Set = [.horizontal, .vertical]) -> some View {
        modifier(DraggableSnapBack(axes: axes))
    }

    /// Adds swipe-to-reveal action buttons.
    public func motionSwipeActions(leading: [SwipeAction] = [], trailing: [SwipeAction] = []) -> some View {
        modifier(SwipeActionsModifier(leading: leading, trailing: trailing))
    }

    // MARK: - Loading

    /// Overlays a skeleton loading placeholder when loading.
    public func skeleton(isLoading: Bool, baseColor: Color = Color.gray.opacity(0.3)) -> some View {
        modifier(SkeletonModifier(isLoading: isLoading, baseColor: baseColor))
    }

    // MARK: - Particles

    /// Adds a confetti burst overlay triggered by a boolean.
    public func confetti(trigger: Binding<Bool>, particleCount: Int = 50) -> some View {
        modifier(ConfettiModifier(trigger: trigger, particleCount: particleCount))
    }

    /// Adds a continuous snowfall overlay.
    public func snowfall(flakeCount: Int = 80) -> some View {
        modifier(SnowfallModifier(flakeCount: flakeCount))
    }

    /// Adds a fireworks burst overlay triggered by a boolean.
    public func fireworks(trigger: Binding<Bool>) -> some View {
        modifier(FireworksModifier(trigger: trigger))
    }
}
