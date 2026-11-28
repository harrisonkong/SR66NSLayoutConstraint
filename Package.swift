// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SR66NSLayoutConstraint",
    
    platforms: [
        .iOS(.v13)
    ],
    
    products: [
        .library(
            name: "SR66NSLayoutConstraint",
            targets: ["SR66NSLayoutConstraint"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/harrisonkong/SR66UIViewLengthCalculationBasis",
            from: "1.0.0"
        ),
        .package(
            url: "https://github.com/harrisonkong/SR66UIDeviceUtilities",
            from: "1.0.0"
        )
    ],
    targets: [
        .target(
            name: "SR66NSLayoutConstraint",
            dependencies: [
                .product(
                    name: "SR66UIViewLengthCalculationBasis",
                    package: "SR66UIViewLengthCalculationBasis"
                ),
                .product(
                    name: "SR66UIDeviceUtilities",
                    package: "SR66UIDeviceUtilities"
                )
            ]
        )
    ]
)
