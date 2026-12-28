// swift-tools-version: 5.9
//
// DivKit + VGSL + LayoutKit are EMBEDDED in the binary (no external dep needed).
// Only RevenueMonkey and SupermindCMS remain as external SPM dependencies since
// they are @_exported to consumers.

import PackageDescription

let package = Package(
    name: "OnboardFlowKit",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "OnboardFlowKit",
            targets: ["OnboardFlowKitTarget"]
        )
    ],
    dependencies: [
        // RevenueMonkey:  so host apps can take newer 1.x releases without an SPM conflict.
        // The binary is compiled against 1.0.0 (library evolution enabled).
        .package(url: "https://github.com/Superminds-App/RevenueMonkeySwift-Distribution", from: "1.0.0"),
        .package(url: "https://github.com/AperoVN/SupermindCMSSwift-Distribution", exact: "1.0.2")
    ],
    targets: [
        .binaryTarget(
            name: "OnboardFlowKitBinary",
            url: "https://github.com/AperoVN/SupermindOnboardSwift-Distribution/releases/download/1.6.0/OnboardFlowSDK-1.6.0.zip",
            checksum: "120870ae193644a6ac161eed5fdaa874594a028792ae37516c2aebc2fe468be0"
        ),
        .target(
            name: "OnboardFlowKitTarget",
            dependencies: [
                "OnboardFlowKitBinary",
                .product(name: "RevenueMonkey", package: "RevenueMonkeySwift-Distribution"),
                .product(name: "RevenueMonkeyUI", package: "RevenueMonkeySwift-Distribution"),
                .product(name: "SupermindCMSSwift", package: "SupermindCMSSwift-Distribution")
            ],
            path: "Sources/OnboardFlowKitTarget"
        )
    ]
)
