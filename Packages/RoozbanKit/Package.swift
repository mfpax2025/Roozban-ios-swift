// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "RoozbanKit",
    defaultLocalization: "fa",
    platforms: [.iOS(.v26), .macOS(.v15)],
    products: [
        .library(name: "RoozbanCore", targets: ["RoozbanCore"]),
        .library(name: "RoozbanData", targets: ["RoozbanData"]),
        .library(name: "RoozbanFeatures", targets: ["RoozbanFeatures"]),
        .executable(name: "roozban-tools", targets: ["RoozbanTools"]),
    ],
    targets: [
        .target(name: "CSQLite"),
        .target(name: "RoozbanCore"),
        .target(name: "RoozbanData", dependencies: ["RoozbanCore", "CSQLite"]),
        .target(name: "RoozbanFeatures", dependencies: ["RoozbanCore"]),
        .executableTarget(name: "RoozbanTools", dependencies: ["RoozbanCore"]),
        .testTarget(name: "RoozbanCoreTests", dependencies: ["RoozbanCore"]),
        .testTarget(name: "RoozbanDataTests", dependencies: ["RoozbanData"]),
        .testTarget(name: "RoozbanFeaturesTests", dependencies: ["RoozbanFeatures"]),
    ],
    swiftLanguageModes: [.v6]
)
