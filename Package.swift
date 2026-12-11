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
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.45/Kamera.xcframework.zip",
      checksum: "2d55de57cb9460ceb86b132a4dd6a5ecee03152e24d340ae52a346fa5aeb0cf3"
    ),
    .binaryTarget(
      name: "KameraVision",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.45/KameraVision.xcframework.zip",
      checksum: "e90af72b6712e063b0bb702196155eb5339793c962d79eb71f6c71b526b76804"
    ),
    .binaryTarget(
      name: "KameraTesting",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.45/KameraTesting.xcframework.zip",
      checksum: "7d1764f0c9605e7696de41d9dc2c0ec90551097b7eba24e201478faccdc88035"
    ),
  ]
)
