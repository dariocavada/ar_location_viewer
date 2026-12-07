## Unreleased
* Added a built-in radar widget in the AR view to show POI direction when annotations are off-screen.

## 4.0.0
* Added Swift Package Manager support while retaining CocoaPods compatibility.
* Migrated the example iOS app to Swift Package Manager and the UIScene lifecycle.
* Updated the minimum toolchain to Flutter 3.44 and Dart 3.12.
* Updated Android to AGP 9.3, Gradle 9.5, Java 17, compile SDK 37, and minimum SDK 24.
* Updated all direct dependencies, including camera 0.12 and permission_handler 13.
* Declared the Android camera, location, and high-rate sensor permissions in the plugin manifest.
* Fixed degree normalization for angles greater than 360 degrees.
* Fixed asynchronous camera disposal and guarded state updates after widget disposal.

## 3.0.4
* Fixed an issue with landscape view that caused images to appear vertically distorted.
* Updated dependencies to the latest package versions.
* Update Android Java sourceCompatibility and targetCompatibility = JavaVersion.VERSION_17

## 3.0.3
* Added customizable message for when the user is too far away in ar_location_widget

## 3.0.2
* Added customizable message for when the user is too far away.

## 3.0.1
* Updated all dependencies to the latest available version.  
* For Android: updated Gradle.
* Improved AR camera realism: dynamic FOV calculation, lens distortion correction, optimized resolution and aspect ratio handling.


## 3.0.0
* Updated all dependencies to the latest available version.  
* For Android: updated Kotlin, Java, and Gradle.

## 2.0.15 
* Updated ar_camera.dart, better dispose handling and exception if no camera found.

## 2.0.14 
* Updated camera, permission_handler and plugin_platform_interface
* Changed Android package to eu.suggesto.ar_location_viewer  

## 2.0.13
* Updated geolocator and native_device_orientation
* Updated gradle 
* Updated example and added the HIGH_SAMPLING_RATE_SENSORS android permission

## 2.0.12
* Change readme.md to solve an exeption for latest Android version (14)

## 2.0.11

* Added final StreamController<ArSensor> _arSensor = StreamController<ArSensor>.broadcast(); (stream errors otherwise)

## 2.0.10

* Force text color to black for debug info windows

## 2.0.9

* Updated dependencies

## 2.0.4

* Updated some wrong classes

## 2.0.3

* Update for iOS podspec

## 2.0.2

* Update dependencies (geolocator 10.1.0)

## 1.0.0

* Add documentation.

## 0.0.5

* Resolve bug.

## 0.0.4

* Filter pitch.

## 0.0.3

* Update example with fake annotation.
* Resolve offset for overlap annotation sort annotation for distance user

## 0.0.2

*  Update example.

## 0.0.1

*  Describe initial release.
