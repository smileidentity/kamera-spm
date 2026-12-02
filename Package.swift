// swift-tools-version: 6.0
// Generated — do not hand-edit.
//
// Every `url:` and `checksum:` below is rewritten on each release to point at that release's
// assets. Editing them here is pointless: the next release overwrites the file.
import PackageDescription

let package = Package(
  name: "Kamera",
  // iOS only: the shipped xcframeworks carry device + simulator slices.
  platforms: [
    .iOS(.v15)
  ],
  products: [
    .library(name: "Kamera", targets: ["Kamera"]),
    // Vision adapter — a separate product so non-ML consumers pay zero bytes.
    // Binary targets carry no dependency edges of their own, so each product names the
    // transitive set explicitly.
    .library(name: "KameraVision", targets: ["KameraVision", "Kamera"]),
    // Replay test kit. Test-scoped: consumed by test targets and sample apps, never a
    // partner's release graph.
    .library(name: "KameraTesting", targets: ["KameraTesting", "Kamera"]),
  ],
  targets: [
    .binaryTarget(
      name: "Kamera",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.44/Kamera.xcframework.zip",
      checksum: "7495eea2a89efd2c2caf79e7ed93b588f7ab3a38022ac5a2469105e834161ccf"
    ),
    .binaryTarget(
      name: "KameraVision",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.44/KameraVision.xcframework.zip",
      checksum: "7c5aaa071d4cdcc5ec10e91c353a4366a31f76860108e929faf12760c849ca06"
    ),
    .binaryTarget(
      name: "KameraTesting",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.44/KameraTesting.xcframework.zip",
      checksum: "013cb7330a3cc5a2ec273d21124a024bf3435792de4ecc3baf2ba23a677cadff"
    ),
  ]
)
