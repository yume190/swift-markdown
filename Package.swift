// swift-tools-version:5.5.0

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
            "0.5.0"..<"1.0.0"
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
            url: "https://github.com/yume190/swift-markdown/releases/download/0.5.0/Markdown.xcframework.zip",
            checksum: "697fc28c4dbfe903ae5e5f8e66d86a449bcceff4349423379d15a37ff61654e6"
        ),
        .target(
            name: "CAtomic_Aggregation",
            dependencies: [.target(name: "CAtomic")]
        ),
        .binaryTarget(
            name: "CAtomic",
            url: "https://github.com/yume190/swift-markdown/releases/download/0.5.0/CAtomic.xcframework.zip",
            checksum: "79cf9e27ba43493a5534fc50dafce0a705929e05a2a267fb9c83b47b96b61833"
        )
    ]
)