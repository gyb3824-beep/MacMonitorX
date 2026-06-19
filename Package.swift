// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "MacMonitorX",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "MacMonitorX", targets: ["MacMonitorX"]),
        .executable(name: "MacMonitorXChecks", targets: ["MacMonitorXChecks"])
    ],
    targets: [
        .target(
            name: "MacMonitorXCore",
            path: "MacMonitorX",
            exclude: ["App", "Views", "Assets.xcassets"]
        ),
        .executableTarget(
            name: "MacMonitorX",
            dependencies: ["MacMonitorXCore"],
            path: "MacMonitorX",
            exclude: ["AIAnalyzer", "Models", "Monitors", "Utilities", "Assets.xcassets"]
        ),
        .executableTarget(
            name: "MacMonitorXChecks",
            dependencies: ["MacMonitorXCore"],
            path: "Tests/MacMonitorXChecks"
        )
    ]
)
