import SwiftUI

// MARK: - Shake Geometry Effect

/// A GeometryEffect that produces a horizontal shake animation.
public struct ShakeGeometryEffect: GeometryEffect {
    public var amount: CGFloat
    public var shakes: Int

    public var animatableData: CGFloat {
        get { amount }
        set { amount = newValue }
    }

    public init(amount: CGFloat, shakes: Int = 3) {
        self.amount = amount
        self.shakes = shakes
    }

    public func effectValue(size: CGSize) -> ProjectionTransform {
        let translation = amount * sin(CGFloat(shakes) * .pi * amount)
        return ProjectionTransform(CGAffineTransform(translationX: translation, y: 0))
    }
}

// MARK: - Flip Geometry Effect

/// A GeometryEffect for 3D flip rotations.
public struct FlipGeometryEffect: GeometryEffect {
    public var angle: Double
    public var axis: (x: CGFloat, y: CGFloat, z: CGFloat)

    public var animatableData: Double {
        get { angle }
        set { angle = newValue }
    }

    public init(angle: Double, axis: (x: CGFloat, y: CGFloat, z: CGFloat) = (0, 1, 0)) {
        self.angle = angle
        self.axis = axis
    }

    public func effectValue(size: CGSize) -> ProjectionTransform {
        let radians = CGFloat(angle * .pi / 180)
        var transform3D = CATransform3DIdentity
        transform3D.m34 = -1 / 500
        transform3D = CATransform3DRotate(transform3D, radians, axis.x, axis.y, axis.z)
        transform3D = CATransform3DTranslate(transform3D, -size.width / 2, -size.height / 2, 0)

        let affine = ProjectionTransform(CGAffineTransform(translationX: size.width / 2, y: size.height / 2))
        return ProjectionTransform(transform3D).concatenating(affine)
    }
}
