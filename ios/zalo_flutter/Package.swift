// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "zalo_flutter",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(
            name: "zalo-flutter",
            targets: ["zalo_flutter", "ZaloSDK", "ZaloSDKCoreKit"]
        )
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "zalo_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "ZaloSDK",
                "ZaloSDKCoreKit",
            ],
            linkerSettings: [
                .unsafeFlags(["-ObjC"])
            ]
        ),
        .binaryTarget(
            name: "ZaloSDK",
            url: "https://github.com/azhezzzz/zalo_flutter/releases/download/zalosdk-ios-4.1.0927/ZaloSDK.xcframework.zip",
            checksum: "989b1c839fbf0fa0ff352d8e6df3a418e7196692c80940bfcf3c39476ffdb161"
        ),
        .binaryTarget(
            name: "ZaloSDKCoreKit",
            url: "https://github.com/azhezzzz/zalo_flutter/releases/download/zalosdk-ios-4.1.0927/ZaloSDKCoreKit.xcframework.zip",
            checksum: "03f8d6cb3a9b3b27e16eb1b705d318d403855306a7094b17e13ab78cbcc12702"
        ),
    ]
)
