import XCTest
@testable import SwiftMotion

final class SwiftMotionTests: XCTestCase {

    func testVersion() {
        XCTAssertEqual(SwiftMotion.version, "1.0.0")
    }

    func testMotionConfiguration() {
        XCTAssertEqual(MotionConfiguration.defaultDuration, 0.3)
        XCTAssertEqual(MotionConfiguration.defaultSpringResponse, 0.5)
        XCTAssertEqual(MotionConfiguration.defaultSpringDamping, 0.7)
    }

    func testMorphingButtonState() {
        XCTAssertEqual(MorphingButtonState.idle, MorphingButtonState.idle)
        XCTAssertEqual(MorphingButtonState.success, MorphingButtonState.success)
        XCTAssertEqual(MorphingButtonState.failure, MorphingButtonState.failure)
        XCTAssertEqual(MorphingButtonState.loading(progress: 0.5), MorphingButtonState.loading(progress: 0.5))
        XCTAssertNotEqual(MorphingButtonState.idle, MorphingButtonState.success)
    }

    func testConfettiShapeCases() {
        let allCases = ConfettiShape.allCases
        XCTAssertEqual(allCases.count, 3)
        XCTAssert(allCases.contains(.rectangle))
        XCTAssert(allCases.contains(.circle))
        XCTAssert(allCases.contains(.triangle))
    }

    func testCurtainDirection() {
        let horizontal = CurtainDirection.horizontal
        let vertical = CurtainDirection.vertical
        XCTAssertNotNil(horizontal)
        XCTAssertNotNil(vertical)
    }

    func testColorPalette() {
        XCTAssertFalse(Color.motionPalette.isEmpty)
        let randomColor = Color.motionRandom()
        XCTAssertNotNil(randomColor)
    }

    func testShakeGeometryEffect() {
        let effect = ShakeGeometryEffect(amount: 1.0, shakes: 3)
        XCTAssertEqual(effect.amount, 1.0)
        XCTAssertEqual(effect.shakes, 3)
    }

    func testFlipGeometryEffect() {
        let effect = FlipGeometryEffect(angle: 90)
        XCTAssertEqual(effect.angle, 90)
    }

    func testMorphableShapeCases() {
        let allCases = MorphingShape.MorphableShape.allCases
        XCTAssertEqual(allCases.count, 5)
    }
}
