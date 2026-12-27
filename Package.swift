// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "ietf-rfc-9293",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 9293", targets: ["IETF RFC 9293"]),
        .library(
            name: "IETF RFC 9293 Standard Library Integration",
            targets: ["IETF RFC 9293 Standard Library Integration"]
        ),
        .library(
            name: "IETF RFC 9293 Foundation Integration",
            targets: ["IETF RFC 9293 Foundation Integration"]
        ),
    ],
    traits: [
        .trait(name: "Coder", description: "Wire coders for RFC 9293 types")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-791", branch: "main", traits: ["Coder"]),
        .package(
            url: "https://github.com/rule-codes/ietf-rfc-768",
            branch: "main",
            traits: [.trait(name: "Coder", condition: .when(traits: ["Coder"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/binary",
            branch: "main",
            traits: [.trait(name: "Serializer", condition: .when(traits: ["Coder"]))]
        ),
        .package(url: "https://github.com/rule-codes/coder", branch: "main"),
        .package(url: "https://github.com/rule-codes/cursor", branch: "main"),
        .package(url: "https://github.com/rule-codes/parser", branch: "main"),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "IETF RFC 9293",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 791", package: "ietf-rfc-791"),
                .product(name: "IETF RFC 768", package: "ietf-rfc-768"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
                .product(name: "Cursor", package: "cursor", condition: .when(traits: ["Coder"])),
                .product(name: "Parser", package: "parser", condition: .when(traits: ["Coder"])),
                .product(name: "Serializer", package: "serializer", condition: .when(traits: ["Coder"])),
                .product(name: "Binary", package: "binary", condition: .when(traits: ["Coder"])),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .target(
            name: "IETF RFC 9293 Standard Library Integration",
            dependencies: [
                .target(name: "IETF RFC 9293"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "IETF RFC 9293 Foundation Integration",
            dependencies: [
                .target(name: "IETF RFC 9293"),
                .product(name: "IETF RFC 768 Foundation Integration", package: "ietf-rfc-768"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 9293 Tests",
            dependencies: [
                .target(name: "IETF RFC 9293"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 791", package: "ietf-rfc-791"),
                .product(name: "IETF RFC 791 Standard Library Integration", package: "ietf-rfc-791"),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Coder"])),
                .product(name: "Cursor", package: "cursor", condition: .when(traits: ["Coder"])),
                .product(name: "Parser", package: "parser", condition: .when(traits: ["Coder"])),
                .product(name: "Serializer", package: "serializer", condition: .when(traits: ["Coder"])),
            ]
        ),
        .testTarget(
            name: "IETF RFC 9293 Standard Library Integration Tests",
            dependencies: [
                .target(name: "IETF RFC 9293"),
                .target(name: "IETF RFC 9293 Standard Library Integration"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 9293 Foundation Integration Tests",
            dependencies: [
                .target(name: "IETF RFC 9293"),
                .target(name: "IETF RFC 9293 Foundation Integration"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
