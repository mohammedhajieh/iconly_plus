## 1.1.0

* Added 61 new icon concepts in Light, Bold and Broken styles (183 new designs; 483 total icon/style combinations).
* Added essential, technology, commerce, navigation, sports and AI icons, including `menu`, `fingerprint`, `qrCode`, `creditCard`, `car`, `robot` and `trophy`.
* Added 10 social media brand representations and a `faceId` icon in all three styles.
* Added typed `IconlyPlus.light()`, `IconlyPlus.bold()` and `IconlyPlus.broken()` accessors alongside the existing static const API.
* Preserved every existing glyph and working codepoint. Restored the missing Light `arrowUpSquare` mapping while retaining its original Unicode alias.
* Updated the example gallery and added font-mapping and API regression tests.
* No new runtime dependencies. The extension font generator uses lossless TrueType coordinate compression.

## 1.0.7

* **BREAKING CHANGE:** Renamed all `snake_case` icon properties to `lowerCamelCase` to adhere to Dart best practices (e.g., `add_user` is now `addUser`).
* Added `IconlyPlus` as an all-in-one wrapper for all icon styles.
* Created `IconlyPlus.light()`, `IconlyPlus.bold()`, `IconlyPlus.broken()` constructors for easy access to each icon set.
* Resolved all linter warnings and improved code quality.

## 1.0.6

* Bug fixes and performance improvements.

## 1.0.5

* Bug fixes and performance improvements.

## 1.0.4

* Bug fixes and performance improvements.

## 1.0.3

* Bug fixes and performance improvements.

## 1.0.2

* Bug fixes and performance improvements.

## 1.0.1

* Bug fixes and performance improvements.
    
## 1.0.0

* Initial release. In this version, we are supporting these icon sets:
    * Light
    * Bold
    * Broken