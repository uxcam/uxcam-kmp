// swift-tools-version:5.9
import PackageDescription

// `version` and `checksum` are stamped by .github/workflows/release.yml: it builds
// UXCamKMP.xcframework.zip, uploads it as the release asset for `version`, and rewrites
// both values so the tagged manifest matches the exact asset. Do not edit them by hand.
// On main the version stays at this unreleased placeholder. The release workflow stamps the
// real version and checksum into the immutable release-tag commit.
let version = "1.0.2"
let checksum = "2f91fee406424a16417686bf6591c7786391b73b1aca571b995fd19f569dc00d"

let package = Package(
    name: "UXCamKMP",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "UXCamKMP",
            targets: ["UXCamKMPBinary", "UXCamKMPKit"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/uxcam/uxcam-ios", exact: "3.12.0")
    ],
    targets: [
        .binaryTarget(
            name: "UXCamKMPBinary",
            url: "https://github.com/uxcam/uxcam-kmp/releases/download/v\(version)/UXCamKMP.xcframework.zip",
            checksum: checksum
        ),
        .target(
            name: "UXCamKMPKit",
            dependencies: [
                "UXCamKMPBinary",
                .product(name: "UXCam", package: "uxcam-ios")
            ],
            path: "spm/UXCamKMPKit"
        )
    ]
)
