// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftMotion",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "SwiftMotion",
            targets: ["SwiftMotion"]
        )
    ],
    targets: [
        .target(
            name: "SwiftMotion",
            path: "Sources/SwiftMotion"
        ),
        .testTarget(
            name: "SwiftMotionTests",
            dependencies: ["SwiftMotion"],
            path: "Tests/SwiftMotionTests"
        )
    ]
)
