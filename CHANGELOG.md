# Changelog

## 2.0.0 (unreleased)

- **Breaking:** The UXCam iOS SDK is linked only via Swift Package Manager
  ([uxcam-ios](https://github.com/uxcam/uxcam-ios)). The Gradle plugin no longer adds a `UXCam`
  CocoaPod for `kotlin("native.cocoapods")` builds; `1.0.2` is the last version that does.
- **Breaking:** Kotlin CocoaPods projects must add `uxcam-ios` to the iOS app target in Xcode and
  use a static Kotlin framework. The plugin warns when the CocoaPods plugin is applied, when a
  `pod("UXCam")` is still declared, and when an iOS Kotlin framework is dynamic.
- Updated the UXCam iOS SDK to 3.13.1:
  - The app's deployment target must be iOS 15.0 or later; a lower one now fails the build.
  - Network logging is on by default, as it already is on Android. A session captures requests only
    when the network capture setting in the UXCam dashboard also allows it.
  - `addVerificationListener` reports the result of every session start on iOS, not only the first.
    This matches Android.

Earlier releases: see [GitHub Releases](https://github.com/uxcam/uxcam-kmp/releases).
