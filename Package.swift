// swift-tools-version:5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let VERSION_NETWORK_REACHABILITY: PackageDescription.Version = "3.0.0"

let package = Package(
    name: "PayUIndia-Analytics",
    platforms: [.iOS(.v15)],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "PayUIndia-Analytics",
            targets: ["PayUAnalyticsWrapper"]),
    ],
    dependencies: [
        .package(name: "PayUIndia-NetworkReachability", url: "https://github.com/payu-intrepos/PayUNetworkReachability-iOS.git", from: VERSION_NETWORK_REACHABILITY),
    ],
    targets: [
        .binaryTarget(name: "PayUAnalytics", path: "./PayUAnalyticsKit.xcframework"),
        .target(
            name: "PayUAnalyticsWrapper",
            dependencies: [
                "PayUAnalytics",
                .product(name: "PayUIndia-NetworkReachability", package: "PayUIndia-NetworkReachability"),
            ],
            path: "Sources/PayUAnalyticsWrapper"
        ),
    ]
)
