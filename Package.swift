// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "swift-plugin-spm-test-beautified",
    platforms: [
      .macOS("12.0"),
      .iOS("15.0")
    ],
    products: [
        .plugin(name: "SPMTestBeautified", targets: ["SPMTestBeautified"])
    ],
    dependencies: [
//      .package(url: "https://github.com/apple/swift-package-manager.git", branch: "main")
      .package(path: "../swift-package-manager"),
    ],
    targets: [
        .plugin(
            name: "SPMTestBeautified",
            capability: .command(intent:
                    .custom(
                        verb: "spm-test-beautified",
                        description: "Holds all test output until the end. Then lists failed tests only"))),
        .target(name: "FooLib"),
        .executableTarget(
          name: "test-runner",
          dependencies: [.product(name: "Commands", package: "swift-package-manager")]),
        .testTarget(
            name: "SPMTestBeautifiedTests",
            dependencies: ["FooLib"]),
    ]
)
