// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "flutter_sound_core",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "flutter_sound_core", targets: ["flutter_sound_core"])
    ],
    targets: [
        .target(
            name: "flutter_sound_core",
            path: "ios",
            sources: ["Classes"],
            // Symlinks to the headers in ios/Classes, laid out so that consumers
            // can keep using `#import <flutter_sound_core/Flauto.h>`.
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("MediaPlayer"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("UIKit"),
                .linkedLibrary("c++")
            ]
        )
    ],
    // Same dialect as the CocoaPods build.
    cxxLanguageStandard: .gnucxx14
)
