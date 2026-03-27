// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "TicTacToe",
    platforms: [
       .macOS(.v13)
    ],
    dependencies: [
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
        .package(url: "https://github.com/apple/swift-nio.git", from: "2.65.0"),
        .package(url: "https://github.com/Swinject/Swinject.git", from: "2.9.0"),
        .package(url: "https://github.com/vapor/leaf.git", from: "4.3.0"),
    ],
    targets: [
        .target(
            name: "App",
            dependencies: [
                .target(name: "Domain"),
                .target(name: "Datasource"),
                .target(name: "Web"),
                .target(name: "DI"),
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Leaf", package: "leaf"),
                .product(name: "NIOCore", package: "swift-nio"),
                .product(name: "NIOPosix", package: "swift-nio"),
                .product(name: "Swinject", package: "Swinject"),
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "Domain",
            swiftSettings: swiftSettings
        ),
        .target(
            name: "Datasource",
            dependencies: [.target(name: "Domain")],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "Web",
            dependencies: [
                .target(name: "Domain"),
                .target(name: "Datasource"),
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Leaf", package: "leaf"),
            ],
            swiftSettings: swiftSettings
        ),
        .target(
            name: "DI",
            dependencies: [
                .target(name: "Domain"),
                .target(name: "Datasource"),
                .target(name: "Web"),
                .product(name: "Swinject", package: "Swinject"),
            ],
            swiftSettings: swiftSettings
        ),
        .executableTarget(
            name: "Run",
            dependencies: [.target(name: "App")],
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "TicTacToeTests",
            dependencies: [
                .target(name: "App"),
                .product(name: "VaporTesting", package: "vapor"),
            ],
            swiftSettings: swiftSettings
        )
    ]
)

var swiftSettings: [SwiftSetting] { [
    .enableUpcomingFeature("ExistentialAny"),
] }
