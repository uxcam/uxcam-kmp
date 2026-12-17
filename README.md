# UXCam Kotlin Multiplatform

UXCam session recording and product analytics for Kotlin Multiplatform applications. The shared
Kotlin API uses the native UXCam SDK on Android and iOS.

## Install

Apply the UXCam plugin to your shared module:

```kotlin
plugins {
    id("com.uxcam.kmp") version "<version>"
}
```

The plugin adds `uxcam-kmp` to `commonMain` and adds `uxcam-compose` when Compose is detected.
Android receives the native UXCam SDK transitively.

For multi-module projects, declare the Kotlin and Android plugins once in the root build with
`apply false`.

### Link the iOS SDK

The native UXCam iOS SDK is linked by the final iOS application through **Swift Package
Manager** only:

1. In Xcode, add the package `https://github.com/uxcam/uxcam-ios` (version `3.13.1`) to the iOS
   app target.
2. Build the shared Kotlin framework as a static framework (`isStatic = true`). UXCam is linked by
   the app, not into the Kotlin framework.

The iOS app needs a deployment target of iOS 15.0 or later.

### CocoaPods support removed

`2.0.0` removes CocoaPods support for the UXCam iOS SDK. The Gradle plugin no longer adds a
`UXCam` pod when the shared module uses `kotlin("native.cocoapods")`. **`1.0.2` is the last
version that adds the UXCam CocoaPod.**

When upgrading a Kotlin CocoaPods project from `1.x` to `2.0.0`:

1. Remove any `pod("UXCam")` from the `cocoapods { }` block, and any `pod 'UXCam'` from the iOS
   app's `Podfile`.
2. Make the Kotlin framework static: `cocoapods { framework { isStatic = true } }`.
3. Add `https://github.com/uxcam/uxcam-ios` (version `3.13.1`) to the iOS app target in Xcode, then
   run `pod install` and rebuild. Your shared module can stay a CocoaPods dependency; only UXCam
   moves to Swift Package Manager.

While the CocoaPods plugin is applied, the UXCam plugin logs a warning with these steps. Silence it
with `uxcamKmp { iosLinkReminder.set(false) }` once UXCam is added.

### Install without the Gradle plugin

You can add the shared library directly, but must configure iOS linking yourself:

```kotlin
kotlin {
    sourceSets {
        commonMain.dependencies {
            implementation("com.uxcam:uxcam-kmp:<version>")
        }
    }
}
```

### Native iOS application

Add the prebuilt package in Xcode, then `import UXCamKMP`:

```text
https://github.com/uxcam/uxcam-kmp
```

## Start UXCam

```kotlin
import com.uxcam.kmp.KMPUXCamBlur
import com.uxcam.kmp.UXCamKMP
import com.uxcam.kmp.uxcamConfiguration

UXCamKMP.startWithConfiguration(
    uxcamConfiguration("YOUR_UXCAM_APP_KEY") {
        enableCrashHandling = true
        occlusions = listOf(
            KMPUXCamBlur(screens = listOf("PaymentScreen")),
        )
    },
)

UXCamKMP.tagScreenName("Home")
UXCamKMP.logEvent("checkout_started", mapOf("cart_size" to 3))
UXCamKMP.setUserIdentity("user-42")
```

Screen names must be tagged explicitly with `tagScreenName`.

The shared API also supports session control, user and session properties, screen-name ignore
lists, bug and exception reporting, privacy occlusion, recording controls, consent management,
verification callbacks, upload status, and dashboard URLs.

## Compose occlusion

For Compose Multiplatform, apply `uxcamOcclude` to sensitive content:

```kotlin
Text(
    text = "Sensitive content",
    modifier = Modifier.uxcamOcclude("payment-card"),
)
```

Startup occlusion rules are configured through `uxcamConfiguration`. Runtime blur and overlay
rules are additive until `UXCamKMP.removeOcclusion()` is called.

## Supported platforms

- Android 24+
- iOS 15+

If your module also builds for other platforms, don't apply the plugin. Add
`com.uxcam:uxcam-kmp` to `androidMain` and `iosMain` instead.

## Requirements

- Kotlin 2.4.0+
- JDK 17
- Android compile SDK 35+
- Xcode 26+
