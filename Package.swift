// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillOctopusAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.11.19")
    ],
    targets: [
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/d124225fb1a22836a2e254a7a575307e0232e6fbfb4bb6948b157a9549d94666/WindMillOctopusAdapter.xcframework.zip", checksum: "d124225fb1a22836a2e254a7a575307e0232e6fbfb4bb6948b157a9549d94666"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ])
    ]
)
