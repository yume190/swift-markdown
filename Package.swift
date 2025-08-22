// swift-tools-version:5.7.0

import PackageDescription
import Foundation

let package = Package(
    name: "swift-markdown",
    products: [
        .library(
            name: "Markdown",
            targets: ["Markdown_Aggregation"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/yume190/swift-cmark",
            "0.6.0"..<"1.0.0"
        )
    ],
    targets: [
        .target(
            name: "Markdown_Aggregation",
            dependencies: [
                .target(name: "Markdown"),
                "CAtomic_Aggregation",
                .product(
                    name: "cmark-gfm",
                    package: "swift-cmark"
                ),
                .product(
                    name: "cmark-gfm-extensions",
                    package: "swift-cmark"
                )
            ]
        ),
        .binaryTarget(
            name: "Markdown",
            url: "https://github.com/yume190/swift-markdown/releases/download/0.6.0/Markdown.xcframework.zip",
            checksum: "4d106f4193e242a7729138cd665b1b7279a7a00d2e1e2f71b34a0ebb8f76b7f0"
        ),
        .target(
            name: "CAtomic_Aggregation",
            dependencies: [.target(name: "CAtomic")]
        ),
        .binaryTarget(
            name: "CAtomic",
            url: "https://github.com/yume190/swift-markdown/releases/download/0.6.0/CAtomic.xcframework.zip",
            checksum: "5087845aefe9a1ac27ad4a9366c964b10a9b5c56cba0fa189f84c3aa5a2a74dd"
        )
    ]
)