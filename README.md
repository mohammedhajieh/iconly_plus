<div align="center">

**🇯🇴 MADE IN JORDAN · صنع في الأردن 🇯🇴**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/mohammedhajieh/iconly_plus/main/assets/image/iconly_plus_dark.svg">
  <img src="https://raw.githubusercontent.com/mohammedhajieh/iconly_plus/main/assets/image/iconly_plus_white.svg" width="100%" alt="Iconly Plus">
</picture>

# Iconly Plus

**Proudly developed in Jordan. Built for developers worldwide.**

[![Made in Jordan](https://img.shields.io/badge/Made%20in-Jordan-007A3D?style=for-the-badge&labelColor=CE1126)](#maintainer)

**One icon library. Three signature styles. Endless ways to build.**

[![Pub Version](https://img.shields.io/pub/v/iconly_plus)](https://pub.dev/packages/iconly_plus)
[![Pub Points](https://img.shields.io/pub/points/iconly_plus)](https://pub.dev/packages/iconly_plus/score)
[![Pub Likes](https://img.shields.io/pub/likes/iconly_plus)](https://pub.dev/packages/iconly_plus/score)
[![Flutter CI](https://github.com/mohammedhajieh/iconly_plus/actions/workflows/flutter-ci.yml/badge.svg?branch=main)](https://github.com/mohammedhajieh/iconly_plus/actions/workflows/flutter-ci.yml)
[![GitHub Stars](https://img.shields.io/github/stars/mohammedhajieh/iconly_plus)](https://github.com/mohammedhajieh/iconly_plus/stargazers)

[![483 designs](https://img.shields.io/badge/483-icon%20designs-087ba1?style=flat-square)](#icon-preview)
[![183 new designs](https://img.shields.io/badge/183-new%20designs-087ba1?style=flat-square)](#whats-new-in-110)
[![3 styles](https://img.shields.io/badge/3-signature%20styles-087ba1?style=flat-square)](#usage)
[![Zero dependencies](https://img.shields.io/badge/0-external%20runtime%20dependencies-087ba1?style=flat-square)](#why-iconly-plus)

**Light · Bold · Broken — designed for the Flutter community.**

[Pub.dev](https://pub.dev/packages/iconly_plus) · [Icon preview](#icon-preview) · [Getting started](#getting-started) · [Changelog](https://github.com/mohammedhajieh/iconly_plus/blob/main/CHANGELOG.md)

</div>

---

Developed and maintained in Jordan by Mohammad Al-Hajjeeh, Iconly Plus brings the classic Iconly collection together with new, independently drawn icons for modern Flutter applications. Use the same familiar `Icon` widget, with font-based icons that fit naturally into your UI.

## What's new in 1.1.0

- **61 new icon concepts**, available in all three styles — **183 new designs**.
- **483 total icon/style combinations** (161 per style).
- **10 social media brand representations** and a face recognition icon.
- New typed style accessors alongside the familiar static icon classes.
- Expanded searchable example gallery, font regression tests, and automated Flutter checks.
- Existing icon constants and working codepoints retained; no new runtime dependencies.

> The examples below target version 1.1.0. The Pub.dev badge shows the currently published version.

## Icon preview

<div align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/mohammedhajieh/iconly_plus/main/assets/image/showcase_dark.svg">
    <img src="https://raw.githubusercontent.com/mohammedhajieh/iconly_plus/main/assets/image/showcase_light.svg" width="100%" alt="Actual Iconly Plus samples in Light, Bold and Broken, including all ten social media icons">
  </picture>
</div>

<div align="center">

**[Explore all 183 new designs →](https://github.com/mohammedhajieh/iconly_plus/blob/main/tool/icons/preview.svg)**

</div>

## Why Iconly Plus?

| Feature | Details |
| --- | --- |
| Three styles | Light outlines, Bold silhouettes and Broken outlines |
| Simple API | Static const `IconData` values for the standard Flutter `Icon` widget |
| Lightweight | Font-based icons; compatible with icon tree shaking when using static const values |
| Modern Dart | Dart >= 3.0.0 < 4.0.0 |
| Platforms | Android, iOS, Web, macOS, Windows and Linux |
| Open source | View the source, suggest icons and contribute on GitHub |

## Getting started

Add the published package:

```bash
flutter pub add iconly_plus
```

Or specify the version in your `pubspec.yaml` (when 1.1.0 is available on Pub.dev):

```yaml
dependencies:
  iconly_plus: ^1.1.0
```

Then import the package:

```dart
import 'package:iconly_plus/iconly_plus.dart';
```

## Usage

### Three signature styles

```dart
import 'package:flutter/widgets.dart';
import 'package:iconly_plus/iconly_plus.dart';

class IconlyExample extends StatelessWidget {
  const IconlyExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(IconlyLight.heart, size: 32),
        Icon(IconlyBold.heart, size: 32),
        Icon(IconlyBroken.heart, size: 32),
      ],
    );
  }
}
```

| Style | Class |
| --- | --- |
| Light | `IconlyLight` |
| Bold | `IconlyBold` |
| Broken | `IconlyBroken` |

### New icons

```dart
const Icon(IconlyLight.fingerprint);
const Icon(IconlyBold.creditCard);
const Icon(IconlyBroken.qrCode);
const Icon(IconlyLight.ai);
const Icon(IconlyBold.trophy);
```

### Social media & biometrics

```dart
const Icon(IconlyLight.instagram);
const Icon(IconlyBold.facebook);
const Icon(IconlyBroken.x);
const Icon(IconlyLight.snapchat);
const Icon(IconlyBold.whatsapp);
const Icon(IconlyBroken.faceId);
```

Available social icons: `instagram`, `facebook`, `x`, `snapchat`, `youtube`, `tiktok`, `whatsapp`, `telegram`, `linkedin`, `discord`.

The `faceId` icon represents face scanning visually; it does not perform biometric authentication.

### Optional typed style API

```dart
Icon(IconlyPlus.light().robot);
Icon(IconlyPlus.bold().wifi);
Icon(IconlyPlus.broken().menu);
```

Prefer the static const API for const widgets and reliable icon tree shaking in release builds.

## New icon catalog

All names below are available in Light, Bold and Broken.

| Essentials | Technology | Commerce | Navigation | Everyday |
| --- | --- | --- | --- | --- |
| `menu` | `wifi` | `creditCard` | `map` | `sun` |
| `close` | `wifiOff` | `cash` | `navigation` | `moon` |
| `minus` | `bluetooth` | `delivery` | `gps` | `support` |
| `check` | `qrCode` | `package` | `car` | `robot` |
| `refresh` | `fingerprint` | `store` | `airplane` | `ai` |
| `copy` | `mobile` | `receipt` | `bus` | `trophy` |
| `share` | `laptop` | `gift` | `bicycle` | `medal` |
| `link` | `battery` | `barcode` | `fuel` | `ball` |
| `language` | `cloud` | `cartAdd` | `route` | `building` |
| `moreVertical` | `code` | `coins` | `compass` | `users` |

| Social & biometric icons | | |
| --- | --- | --- |
| `instagram` | `facebook` | `x` |
| `snapchat` | `youtube` | `tiktok` |
| `whatsapp` | `telegram` | `linkedin` |
| `discord` | `faceId` | |

## Run the example

Browse the full collection and copy icon names using the included Flutter example.

```bash
git clone https://github.com/mohammedhajieh/iconly_plus.git
cd iconly_plus/example
flutter pub get
flutter run -d chrome
```

## Contributing

Have an icon in mind? [Open an issue](https://github.com/mohammedhajieh/iconly_plus/issues/new) with the icon name, intended use and a description or sketch. Pull requests are welcome.

The vector sources and reproducible font generator are documented in [tool/icons](https://github.com/mohammedhajieh/iconly_plus/tree/main/tool/icons).

## License & attribution

See the [LICENSE](https://github.com/mohammedhajieh/iconly_plus/blob/main/LICENSE) for the software license and original Iconly attribution.

The social media icons are independently drawn monochrome representations, not official brand assets. Brand names and trademarks belong to their respective owners. Follow applicable brand usage and redistribution guidelines. Iconly Plus is not affiliated with or endorsed by those brands.

## Maintainer

**Mohammad Al-Hajjeeh** — Flutter developer from Jordan 🇯🇴

[GitHub](https://github.com/mohammedhajieh) · [LinkedIn](https://www.linkedin.com/in/mohammed-hajieh/) · [Portfolio](https://mohammedhajieh.github.io/Portfolio/)

<div align="center">

**Building something with Iconly Plus?**

Share your project, [suggest the next icon](https://github.com/mohammedhajieh/iconly_plus/issues/new), or support the collection with a [GitHub star](https://github.com/mohammedhajieh/iconly_plus) and a [Pub.dev like](https://pub.dev/packages/iconly_plus).

**Made in Jordan 🇯🇴 · Shared with the world. 💙**

</div>
