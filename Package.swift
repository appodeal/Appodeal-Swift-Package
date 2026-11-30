// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AppodealSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "AppodealSDK", targets: ["AppodealSDK"]),
    ],
    dependencies: [
        // swift-protobuf is deliberately absent. The core target links it from source and
        // builds as a static library, so libtool has already folded the whole runtime into
        // Appodeal.xcframework — declaring the package here compiled and linked a second copy
        // and every consumer died on `ld: 5905 duplicate symbols`, each pair one object in
        // SwiftProtobuf.o and one in Appodeal.framework/Appodeal(...). The core imports it
        // @_implementationOnly, so it is named by neither the public API nor the shipped
        // .swiftinterface and consumers never need the module.
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-user-messaging-platform.git",
            from: "3.1.0"
        ),
    ],
    targets: [
        .target(
            name: "AppodealSDK",
            dependencies: [
                "Appodeal",
                "AppodealMediationCore",
                "StackConsentManager",
                .product(name: "GoogleUserMessagingPlatform",
                         package: "swift-package-manager-google-user-messaging-platform"),
            ],
            path: "Sources/AppodealSDK",
            linkerSettings: [
                .linkedFramework("AdSupport"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("ImageIO"),
                .linkedFramework("MobileCoreServices"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("SafariServices"),
                .linkedFramework("StoreKit"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("WebKit"),
                .linkedLibrary("z"),
            ]
        ),

        // Prebuilt binaries
        .binaryTarget(
            name: "Appodeal",
            url: "https://appodeal-ios.s3.us-west-1.amazonaws.com/Appodeal/SPM/Appodeal/4.4.3/Appodeal.xcframework.zip",
            checksum: "fee224e712f990019d55c45e852c3179b3027f7606348b37997912c3f22dfae0"
        ),
        .binaryTarget(
            name: "AppodealMediationCore",
            url: "https://appodeal-ios.s3.us-west-1.amazonaws.com/Appodeal/SPM/Appodeal/4.4.3/AppodealMediationCore.xcframework.zip",
            checksum: "861e2537164a57a6ffad5492f0d8f35069fce674a8b1737858f93cbe1a0cea6f"
        ),
        .binaryTarget(
            name: "StackConsentManager",
            url: "https://appodeal-ios.s3.us-west-1.amazonaws.com/Appodeal/SPM/Appodeal/4.4.3/StackConsentManager.xcframework.zip",
            checksum: "495ca8a68774155d8826a93ff32304e7ebe3f8330b143380db4ae4245d9c445f"
        ),
    ]
)