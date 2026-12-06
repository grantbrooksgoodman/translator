// swift-tools-version: 6.2

/* Native */
import PackageDescription

let package = Package(
    name: "Translator",
    platforms: [
        .iOS(.v26),
    ],
    products: [
        .library(
            name: "Translator",
            targets: ["Translator"]
        ),
    ],
    targets: [
        .target(
            name: "Translator",
            dependencies: [],
            path: "Sources",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
    ]
)
