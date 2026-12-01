# Changelog

## 2.0.0 (2026-12-01)

- **Breaking:** The UXCam iOS SDK is linked only via Swift Package Manager
  ([uxcam-ios](https://github.com/uxcam/uxcam-ios)). The Gradle plugin no longer adds a `UXCam`
  CocoaPod for `kotlin("native.cocoapods")` builds; `1.0.1` is the last version that does.
- **Breaking:** Kotlin CocoaPods projects must add `uxcam-ios` to the iOS app target in Xcode and
  use a static Kotlin framework. The plugin warns when the CocoaPods plugin is applied, when a
  `pod("UXCam")` is still declared, and when an iOS Kotlin framework is dynamic.
- **Breaking:** Minimum iOS version is 15.0.
- Updated the UXCam iOS SDK to 3.12.0.

Earlier releases: see [GitHub Releases](https://github.com/uxcam/uxcam-kmp/releases).
