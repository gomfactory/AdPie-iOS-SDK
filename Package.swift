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
    static let tag = "1.8.0"
    static let asset = "AdPieSDK.xcframework.zip"
    static let assetURL = "https://github.com/gomfactory/AdPie-iOS-SDK/releases/download/\(tag)/\(asset)"
    static let checksum = "33ad35dbe9368ddf828823681fe20295efe20a14814755ed0d573ac2f91661ba"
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
