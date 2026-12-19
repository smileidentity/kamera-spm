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
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.46/Kamera.xcframework.zip",
      checksum: "9f0dbc63720bf56ae70328451cc0054bb54ee66a20dd40a53adbe0ba883866eb"
    ),
    .binaryTarget(
      name: "KameraVision",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.46/KameraVision.xcframework.zip",
      checksum: "f3e96c7958d44c4b68ea17ef8ac36aa5a10866d758a1509bfa59d709351165c9"
    ),
    .binaryTarget(
      name: "KameraTesting",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.46/KameraTesting.xcframework.zip",
      checksum: "0b2e9c316813c768a85c6c705251b34fe2d664c44eae019fc3cf5c4259ee1921"
    ),
  ]
)
