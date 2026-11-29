// swift-tools-version:5.9

import PackageDescription

let mainURL = "https://sf3-fe-tos.pglstatp-toutiao.com/obj/csj-sdk-static/Debug"

let package = Package(
    name: "GMBaiduAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(
            name: "GMBaiduAdapter",
            targets: ["GMBaiduAdapter"]
        )
    ],
    dependencies: [
        .package(url: "git@github.com:HCongByte/Ads-CN.git", from: "7.9.10")
    ],
    targets: [
        .binaryTarget(
            name: "GMBaiduAdapter",
            url: "\(mainURL)/CSJMBaiduAdapter/10.060.0/CSJMBaiduAdapter.zip",
            checksum: "2128af2bae5b0eae861b793a26b5873cd2a05afdfe95948b3eb84cda7ad5c273"
        ),
        .testTarget(
            name: "GMBaiduAdapterTests",
            dependencies: ["GMBaiduAdapter"]
        )
    ]
)
