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
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.47/Kamera.xcframework.zip",
      checksum: "59e62afefdace027a98f028e47f01453997d4eeaa1e76fa76d7997c0f5372b64"
    ),
    .binaryTarget(
      name: "KameraVision",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.47/KameraVision.xcframework.zip",
      checksum: "68656ebb9fe7cf6ff5af9c534ec7da6de812e8dc1200b912aefc6683db4c103c"
    ),
    .binaryTarget(
      name: "KameraTesting",
      url: "https://github.com/smileidentity/kamera-spm/releases/download/v1.4.1-SNAPSHOT.47/KameraTesting.xcframework.zip",
      checksum: "a42a699fb8475e5472e3a0ec1d47c6c8439e7d4d2e1aa7a1c68192d3361116d5"
    ),
  ]
)
