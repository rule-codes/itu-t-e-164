// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "itu-t-e-164",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ITU T E 164", targets: ["ITU T E 164"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/itu-t-e", branch: "main")
    ],
    targets: [
        .target(
            name: "ITU T E 164",
            dependencies: [.product(name: "ITU T E", package: "itu-t-e")]
        ),
        .testTarget(
            name: "ITU T E 164 Tests",
            dependencies: [
                .target(name: "ITU T E 164")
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
