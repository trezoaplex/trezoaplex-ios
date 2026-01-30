// swift-tools-version: 5.6
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Trezoaplex",
    platforms: [.iOS(.v11),.macOS(.v10_12)],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "Trezoaplex",
            targets: ["Trezoaplex"]),
    ],
    dependencies: [
        .package(url: "https://github.com/trezoaplex-foundation/trezoaplex-swift-program-library", branch: "main")
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages this package depends on.
        .target(
            name: "Trezoaplex",
            dependencies: [
                .product(name: "AuctionHouse", package: "trezoaplex-swift-program-library"),
                .product(name: "CandyMachine", package: "trezoaplex-swift-program-library"),
                .product(name: "TokenMetadata", package: "trezoaplex-swift-program-library"),
                .product(name: "CandyMachineCore", package: "trezoaplex-swift-program-library")
            ]),
        .testTarget(
            name: "TrezoaplexTests",
            dependencies: ["Trezoaplex"]),
    ]
)
