// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "flow",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Flow", targets: ["Flow"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/space", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Quantity"]),
    ],
    targets: [
        .target(
            name: "Flow",
            dependencies: [
                .product(name: "Quantity", package: "quantity"),
                .product(name: "Space", package: "space"),
                .product(name: "Time Quantity", package: "time"),
            ]
        ),
        .testTarget(
            name: "Flow Tests",
            dependencies: [
                .target(name: "Flow")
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
