// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "HapticKit",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "HapticKit",
            targets: ["HapticKit"]
        ),
    ],
    targets: [
        .target(
            name: "HapticKit",
            dependencies: []
        ),
        .testTarget(
            name: "HapticKitTests",
            dependencies: ["HapticKit"]
        ),
    ]
)
