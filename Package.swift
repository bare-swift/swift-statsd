// swift-tools-version: 6.4
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// Copyright (c) 2026 The bare-swift Project Authors.

import PackageDescription

let package = Package(
    name: "swift-statsd",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "StatsD", targets: ["StatsD"])
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-docc-plugin.git", from: "1.4.0"),
        .package(url: "https://github.com/bare-swift/swift-bytes.git", from: "1.0.0")
    ],
    targets: [
        .target(
            name: "StatsD",
            dependencies: [
                .product(name: "Bytes", package: "swift-bytes")
            ],
            linkerSettings: [
                // Double.rounded() lowers to libm's round/rint/floor/ceil/trunc.
                // Without Foundation nothing else links libm on Linux, so an
                // executable that uses StatsD fails to link (RFC-0058).
                .linkedLibrary("m", .when(platforms: [.linux, .android]))
            ]
        ),
        .testTarget(
            name: "StatsDTests",
            dependencies: ["StatsD"],
            resources: [.copy("../Vectors")]
        )
    ]
)
