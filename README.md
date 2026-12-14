# Iconly Plus 🚀 🇯🇴

<img src="https://raw.githubusercontent.com/mohammedhajieh/iconly_plus/main/assets/image/iconly_plus_dark.svg" width="100%" alt="Iconly Plus Banner">

A modern, optimized, and fully updated Flutter package for using Iconly Icons. This version is built to fully support newer Dart (3.0.0+) and Flutter versions, preventing strict `IconData` class conflicts.

---

## 🇯🇴 Developed & Maintained By

This package was modernised and is proudly maintained by **Mohammad Al-Hajjeeh** from Jordan 🇯🇴.

* **GitHub:** [@mohammedhajieh](https://github.com/mohammedhajieh)
* **LinkedIn:** [Mohammed Hajieh](https://www.linkedin.com/in/mohammed-hajieh/)
* **Portfolio:** [mohammedhajieh.github.io/Portfolio](https://mohammedhajieh.github.io/Portfolio/)

---

## 💻 Installation

Add `iconly_plus` to your `pubspec.yaml` file:

```yaml
dependencies:
  iconly_plus: ^1.1.0
```

## 🛠 Usage

Import the package and use it in your Flutter app:

```dart
import 'package:flutter/material.dart';
import 'package:iconly_plus/iconly_plus.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Iconly Plus Example'),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Light Style
            Icon(IconlyLight.addUser, color: Colors.blue, size: 30),
            const SizedBox(width: 20),
            // Bold Style
            Icon(IconlyBold.heart, color: Colors.red, size: 30),
            const SizedBox(width: 20),
            // Broken Style
            Icon(IconlyBroken.camera, color: Colors.green, size: 30),
          ],
        ),
      ),
    );
  }
}
```

## What's new in 1.1.0

**61 new icon concepts · 183 new designs · 483 icon/style combinations.**

| Essential | Technology | Commerce | Navigation | Everyday |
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

### Social media & biometrics

Instagram, Facebook, X, Snapchat, YouTube, TikTok, WhatsApp, Telegram, LinkedIn, Discord, and face recognition (Face ID).

```dart
const Icon(IconlyLight.instagram);
const Icon(IconlyBold.whatsapp);
const Icon(IconlyBroken.faceId);
```

Brand icons are independently drawn, monochrome representations for identification, not official brand asset files. Brand names and trademarks remain the property of their respective owners. Follow each brand's usage guidelines; inclusion does not imply affiliation or endorsement.

All new icons are available in `IconlyLight`, `IconlyBold` and `IconlyBroken`.

```dart
const Icon(IconlyLight.fingerprint);
const Icon(IconlyBold.creditCard);
const Icon(IconlyBroken.qrCode);

// Optional typed accessors for non-const widgets:
Icon(IconlyPlus.light().robot);
```

[View the new icon design sheet](https://github.com/mohammedhajieh/iconly_plus/blob/feature/extended-icons/tool/icons/preview.svg).

The classic collection remains compatible. The three font families and existing working codepoints are unchanged. New icons use static const IconData values; no runtime dependencies were added.
