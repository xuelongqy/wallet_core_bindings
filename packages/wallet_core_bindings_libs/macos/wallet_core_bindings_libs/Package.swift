// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "wallet_core_bindings_libs",
    platforms: [.macOS("12.0")],
    products: [
        .library(name: "wallet-core-bindings-libs", targets: ["wallet_core_bindings_libs"])
    ],
    dependencies: [],
    targets: [
        .target(name: "wallet_core_bindings_libs", dependencies: ["TrustWalletCore"]),
        .binaryTarget(
            name: "TrustWalletCore",
            url: "https://github.com/xuelongqy/wallet-core/releases/download/4.11.2/TrustWalletCore-macos.xcframework.zip",
            checksum: "80d8c36489ef10699754093ab0e4af31be9d586090203651e5c5eb12bf241245"
        )
    ]
)
