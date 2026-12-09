// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ClipCore",
    platforms: [.macOS(.v14)],
    products: [.library(name: "ClipCore", targets: ["ClipCore"])],
    targets: [.target(name: "ClipCore")]
)
