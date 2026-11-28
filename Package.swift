// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RdlaboCapacitorCodescanner",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "RdlaboCapacitorCodescanner",
            targets: ["CodeScannerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0-rc.1")
    ],
    targets: [
        .target(
            name: "CodeScannerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CodeScannerPlugin"),
        .testTarget(
            name: "CodeScannerPluginTests",
            dependencies: ["CodeScannerPlugin"],
            path: "ios/Tests/CodeScannerPluginTests")
    ]
)
