// swift-tools-version: 5.10

import PackageDescription

// The repository ships both frameworks prebuilt, so the package only has to hand them to the consumer.
// Both are dynamic frameworks and carry their own module maps and load commands, which is everything Swift Package Manager needs to link and embed them.
let package = Package(
    name: "MediasoupClient",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "MediasoupClient",
            targets: ["vl_mediasoup_client_ios", "WebRTC"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "vl_mediasoup_client_ios",
            path: "bin/vl_mediasoup_client_ios.xcframework"
        ),
        .binaryTarget(
            name: "WebRTC",
            path: "bin/WebRTC.xcframework"
        )
    ]
)
