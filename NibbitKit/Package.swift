// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "NibbitKit",
    platforms: [.macOS(.v27)],
    products: [
        .library(
            name: "NibbitKit",
            targets: ["NibbitKit"]
        ),
    ],
    targets: [
        .target(
            name: "NibbitKit",
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "NibbitKitTests",
            dependencies: ["NibbitKit"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
