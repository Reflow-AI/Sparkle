// swift-tools-version:5.3
import PackageDescription

// Version is technically not required here, SPM doesn't check
let version = "2.9.4"
// Tag is required to point towards the right asset. SPM requires the tag to follow semantic versioning to be able to resolve it.
// This is a fork of Sparkle 2.9.4 with one fix: updating as a root daemon on macOS 27.3 and later.
// The binary is built from this branch and attached to this fork's release of the same tag.
let tag = "2.9.4-reflow.2"
let checksum = "6e2d0373656de0f386bbdd466e472c7d0dd01b98a365c0db3c0833b538d7b6ea"
let url = "https://github.com/Reflow-AI/Sparkle/releases/download/\(tag)/Sparkle-for-Swift-Package-Manager.zip"

let package = Package(
    name: "Sparkle",
    platforms: [.macOS(.v10_13)], // leaving "10.13" as a breadcrumb for searching
    products: [
        .library(
            name: "Sparkle",
            targets: ["Sparkle"])
    ],
    targets: [
        .binaryTarget(
            name: "Sparkle",
            url: url,
            checksum: checksum
        )
    ]
)
