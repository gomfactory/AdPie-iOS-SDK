// swift-tools-version:5.7
import PackageDescription

// MARK: - Product Name

private enum ProductName {
    static let adPie = "spm-adpie-framework"
}

// MARK: - Target Names

private enum TargetName {
    static let support = "spm-adpie-framework-target"
    static let binary = "AdPieSDK"
}

// MARK: - Release Info

private enum Release {
    static let tag = "1.8.1"
    static let asset = "AdPieSDK.xcframework.zip"
    static let assetURL = "https://github.com/gomfactory/AdPie-iOS-SDK/releases/download/\(tag)/\(asset)"
    static let checksum = "814e03963030652586fff3cda10c965fc0cd7f10855375cb0cf7722a51ffa29b"
}

// MARK: - Package

let package = Package(
    name: ProductName.adPie,
    defaultLocalization: "en",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: ProductName.adPie, targets: [TargetName.support]),
    ],
    targets: [
        .binaryTarget(
            name: TargetName.binary,
            url: Release.assetURL,
            checksum: Release.checksum
        ),
        .target(
            name: TargetName.support,
            dependencies: [.byName(name: TargetName.binary)],
            path: "AdPieSDK/Dependency"
        ),
    ]
)
