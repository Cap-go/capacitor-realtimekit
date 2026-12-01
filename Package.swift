// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorRealtimekit",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorRealtimekit",
            targets: ["CapacitorRealtimekitPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/dyte-in/RealtimeKitCoreiOS.git", from: "1.6.1"),
        .package(url: "https://github.com/cloudflare/realtimekit-ios-ui.git", from: "0.5.7")
    ],
    targets: [
        .target(
            name: "CapacitorRealtimekitPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "RealtimeKit", package: "RealtimeKitCoreiOS"),
                .product(name: "RealtimeKitUI", package: "realtimekit-ios-ui")
            ],
            path: "ios/Sources/CapacitorRealtimekitPlugin"),
        .testTarget(
            name: "CapacitorRealtimekitPluginTests",
            dependencies: ["CapacitorRealtimekitPlugin"],
            path: "ios/Tests/CapacitorRealtimekitPluginTests")
    ]
)
