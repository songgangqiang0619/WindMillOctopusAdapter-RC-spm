// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillOctopusAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.1"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.11.19")
    ],
    targets: [
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/78abd386d801086ed53c67263165f2a5d593dd2de0d7a77b1b39ad43cea0967b/WindMillOctopusAdapter.xcframework.zip", checksum: "78abd386d801086ed53c67263165f2a5d593dd2de0d7a77b1b39ad43cea0967b"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ])
    ]
)
