// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorShareSafari",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorShareSafari",
            targets: ["ShareSafariPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "ShareSafariPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/ShareSafariPlugin"),
        .testTarget(
            name: "ShareSafariPluginTests",
            dependencies: ["ShareSafariPlugin"],
            path: "ios/Tests/ShareSafariPluginTests")
    ]
)
