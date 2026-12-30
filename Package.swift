// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillOctopusAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "OctopusAdapter", targets: ["OctopusAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://gitee.com/zy_octopus/octopus_ios_sdk.git", exact: "26.12.25")
    ],
    targets: [
        .binaryTarget(name: "WindMillOctopusAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/2dca888f3c25f6565a662463a9c8be4cf31efeb2b36404b2f13b59832ead26af/WindMillOctopusAdapter.xcframework.zip", checksum: "2dca888f3c25f6565a662463a9c8be4cf31efeb2b36404b2f13b59832ead26af"),
        .target(name: "OctopusAdapterSupport", dependencies: [
            .target(name: "WindMillOctopusAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "OctopusSDK", package: "octopus_ios_sdk")
        ])
    ]
)
