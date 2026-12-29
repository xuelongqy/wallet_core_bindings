// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "wallet_core_bindings_libs",
    platforms: [.iOS("15.0")],
    products: [
        // If the plugin name contains "_", replace with "-" for the library name.
        .library(name: "wallet-core-bindings-libs", targets: ["wallet_core_bindings_libs"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "wallet_core_bindings_libs",
            dependencies: ["WalletCore", "WalletCoreSwiftProtobuf"]
        ),
        .binaryTarget(
            name: "WalletCore",
            url: "https://github.com/trustwallet/wallet-core/releases/download/4.11.2/WalletCore.xcframework.zip",
            checksum: "985c21c656f5543e33eb075ad4c05b065ab885f8788edd1446c55343bb24833e"
        ),
        .binaryTarget(
            name: "WalletCoreSwiftProtobuf",
            url: "https://github.com/trustwallet/wallet-core/releases/download/4.11.2/WalletCoreSwiftProtobuf.xcframework.zip",
            checksum: "032c33e682cdd19850d19c4f0525b920c2e0f411fa52f1f36855d707533efb12"
        )
    ]
)
