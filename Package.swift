// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillBulukenAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "BulukenAdapter", targets: ["BulukenAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-spm.git", exact: "5.12.1"),
        .package(url: "https://github.com/BLKGit-SPM/AdProfSDK.git", exact: "2.3.0"),
        .package(url: "https://github.com/BLKGit-SPM/BLKDeviceTool.git", exact: "1.0.2")
    ],
    targets: [
        .binaryTarget(name: "WindMillBulukenAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/e454e28961f22b4097d90a2f736fe9036b3c2df648ae861b0971dcea467df33e/WindMillBulukenAdapter.xcframework.zip", checksum: "e454e28961f22b4097d90a2f736fe9036b3c2df648ae861b0971dcea467df33e"),
        .target(name: "BulukenAdapterSupport", dependencies: [
            .target(name: "WindMillBulukenAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-spm"),
            .product(name: "AdProfSDK", package: "adprofsdk"),
            .product(name: "BLKDeviceTool", package: "blkdevicetool")
        ])
    ]
)
