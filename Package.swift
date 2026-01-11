// swift-tools-version: 5.7

import PackageDescription

let package = Package(
    name: "Forum",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v15),
        .watchOS(.v8)
    ],
    products: [
        .library(
            name: "Forum",
            targets: ["Forum"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Forum",
            path: "Sources"
        ),
        .testTarget(
            name: "ForumTests",
            dependencies: ["Forum"],
            path: "Tests"
        )
    ]
)
