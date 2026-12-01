package com.uxcam.kmp.gradle

/**
 * Native UXCam iOS SDK facts. The SDK is delivered only via Swift Package Manager
 * (https://github.com/uxcam/uxcam-ios).
 */
internal object UXCamIosSdk {
    // uxcam-ios 3.12.0+ and the Kotlin/Native 2.4 frameworks in this project both require iOS 15.
    const val MIN_IOS_DEPLOYMENT_TARGET = "15.0"

    // Last uxcam-kmp release whose Gradle plugin added the `UXCam` CocoaPod for Kotlin CocoaPods builds.
    const val LAST_COCOAPODS_RELEASE = "1.0.1"
}

/**
 * Compares two dot-separated version strings numerically (`"2.4.0"` vs `"2.2.21"`). Any
 * pre-release suffix after `-` is ignored, missing components are treated as `0`.
 * Negative if [a] < [b].
 */
internal fun compareVersions(a: String, b: String): Int {
    fun parts(v: String) = v.substringBefore('-').split('.').map { it.toIntOrNull() ?: 0 }
    val aParts = parts(a)
    val bParts = parts(b)
    for (i in 0 until maxOf(aParts.size, bParts.size)) {
        val cmp = aParts.getOrElse(i) { 0 }.compareTo(bParts.getOrElse(i) { 0 })
        if (cmp != 0) return cmp
    }
    return 0
}
