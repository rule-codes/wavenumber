// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "wavenumber",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Wavenumber", targets: ["Wavenumber"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/frequency", branch: "main"),
        .package(url: "https://github.com/rule-codes/velocity", branch: "main"),
    ],
    targets: [
        .target(
            name: "Wavenumber",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Frequency", package: "frequency"),
                .product(name: "Velocity", package: "velocity"),
            ]
        ),
        .testTarget(
            name: "Wavenumber Tests",
            dependencies: [
                .target(name: "Wavenumber")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
