import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iconly_plus/iconly_plus.dart';

void main() {
  final styles = <String, List<IconData>>{
    'IconlyLight': const <IconData>[
      IconlyLight.menu,
      IconlyLight.close,
      IconlyLight.minus,
      IconlyLight.check,
      IconlyLight.refresh,
      IconlyLight.copy,
      IconlyLight.share,
      IconlyLight.link,
      IconlyLight.language,
      IconlyLight.moreVertical,
      IconlyLight.wifi,
      IconlyLight.wifiOff,
      IconlyLight.bluetooth,
      IconlyLight.qrCode,
      IconlyLight.fingerprint,
      IconlyLight.mobile,
      IconlyLight.laptop,
      IconlyLight.battery,
      IconlyLight.cloud,
      IconlyLight.code,
      IconlyLight.creditCard,
      IconlyLight.cash,
      IconlyLight.delivery,
      IconlyLight.package,
      IconlyLight.store,
      IconlyLight.receipt,
      IconlyLight.gift,
      IconlyLight.barcode,
      IconlyLight.cartAdd,
      IconlyLight.coins,
      IconlyLight.map,
      IconlyLight.navigation,
      IconlyLight.gps,
      IconlyLight.car,
      IconlyLight.airplane,
      IconlyLight.bus,
      IconlyLight.bicycle,
      IconlyLight.fuel,
      IconlyLight.route,
      IconlyLight.compass,
      IconlyLight.sun,
      IconlyLight.moon,
      IconlyLight.support,
      IconlyLight.robot,
      IconlyLight.ai,
      IconlyLight.trophy,
      IconlyLight.medal,
      IconlyLight.ball,
      IconlyLight.building,
      IconlyLight.users,
      IconlyLight.instagram,
      IconlyLight.facebook,
      IconlyLight.x,
      IconlyLight.snapchat,
      IconlyLight.youtube,
      IconlyLight.tiktok,
      IconlyLight.whatsapp,
      IconlyLight.telegram,
      IconlyLight.linkedin,
      IconlyLight.discord,
      IconlyLight.faceId,
    ],
    'IconlyBold': const <IconData>[
      IconlyBold.menu,
      IconlyBold.close,
      IconlyBold.minus,
      IconlyBold.check,
      IconlyBold.refresh,
      IconlyBold.copy,
      IconlyBold.share,
      IconlyBold.link,
      IconlyBold.language,
      IconlyBold.moreVertical,
      IconlyBold.wifi,
      IconlyBold.wifiOff,
      IconlyBold.bluetooth,
      IconlyBold.qrCode,
      IconlyBold.fingerprint,
      IconlyBold.mobile,
      IconlyBold.laptop,
      IconlyBold.battery,
      IconlyBold.cloud,
      IconlyBold.code,
      IconlyBold.creditCard,
      IconlyBold.cash,
      IconlyBold.delivery,
      IconlyBold.package,
      IconlyBold.store,
      IconlyBold.receipt,
      IconlyBold.gift,
      IconlyBold.barcode,
      IconlyBold.cartAdd,
      IconlyBold.coins,
      IconlyBold.map,
      IconlyBold.navigation,
      IconlyBold.gps,
      IconlyBold.car,
      IconlyBold.airplane,
      IconlyBold.bus,
      IconlyBold.bicycle,
      IconlyBold.fuel,
      IconlyBold.route,
      IconlyBold.compass,
      IconlyBold.sun,
      IconlyBold.moon,
      IconlyBold.support,
      IconlyBold.robot,
      IconlyBold.ai,
      IconlyBold.trophy,
      IconlyBold.medal,
      IconlyBold.ball,
      IconlyBold.building,
      IconlyBold.users,
      IconlyBold.instagram,
      IconlyBold.facebook,
      IconlyBold.x,
      IconlyBold.snapchat,
      IconlyBold.youtube,
      IconlyBold.tiktok,
      IconlyBold.whatsapp,
      IconlyBold.telegram,
      IconlyBold.linkedin,
      IconlyBold.discord,
      IconlyBold.faceId,
    ],
    'IconlyBroken': const <IconData>[
      IconlyBroken.menu,
      IconlyBroken.close,
      IconlyBroken.minus,
      IconlyBroken.check,
      IconlyBroken.refresh,
      IconlyBroken.copy,
      IconlyBroken.share,
      IconlyBroken.link,
      IconlyBroken.language,
      IconlyBroken.moreVertical,
      IconlyBroken.wifi,
      IconlyBroken.wifiOff,
      IconlyBroken.bluetooth,
      IconlyBroken.qrCode,
      IconlyBroken.fingerprint,
      IconlyBroken.mobile,
      IconlyBroken.laptop,
      IconlyBroken.battery,
      IconlyBroken.cloud,
      IconlyBroken.code,
      IconlyBroken.creditCard,
      IconlyBroken.cash,
      IconlyBroken.delivery,
      IconlyBroken.package,
      IconlyBroken.store,
      IconlyBroken.receipt,
      IconlyBroken.gift,
      IconlyBroken.barcode,
      IconlyBroken.cartAdd,
      IconlyBroken.coins,
      IconlyBroken.map,
      IconlyBroken.navigation,
      IconlyBroken.gps,
      IconlyBroken.car,
      IconlyBroken.airplane,
      IconlyBroken.bus,
      IconlyBroken.bicycle,
      IconlyBroken.fuel,
      IconlyBroken.route,
      IconlyBroken.compass,
      IconlyBroken.sun,
      IconlyBroken.moon,
      IconlyBroken.support,
      IconlyBroken.robot,
      IconlyBroken.ai,
      IconlyBroken.trophy,
      IconlyBroken.medal,
      IconlyBroken.ball,
      IconlyBroken.building,
      IconlyBroken.users,
      IconlyBroken.instagram,
      IconlyBroken.facebook,
      IconlyBroken.x,
      IconlyBroken.snapchat,
      IconlyBroken.youtube,
      IconlyBroken.tiktok,
      IconlyBroken.whatsapp,
      IconlyBroken.telegram,
      IconlyBroken.linkedin,
      IconlyBroken.discord,
      IconlyBroken.faceId,
    ],
  };

  for (final entry in styles.entries) {
    test('${entry.key}: 61 new icons have real font glyphs', () {
      final font = _Font(File('fonts/${entry.key}.ttf').readAsBytesSync());
      expect(entry.value, hasLength(61));
      for (var i = 0; i < entry.value.length; i++) {
        final icon = entry.value[i];
        expect(icon.codePoint, 0xe964 + i);
        expect(icon.fontFamily, entry.key);
        expect(icon.fontPackage, 'iconly_plus');
        final glyph = font.glyphIndex(icon.codePoint);
        expect(glyph, 104 + i);
        expect(font.hasOutline(glyph), isTrue);
      }
      for (var cp = 0xe900; cp <= 0xe963; cp++) {
        expect(font.glyphIndex(cp), greaterThan(0),
            reason: 'Classic icon U+${cp.toRadixString(16)}');
      }
    });
  }

  test('existing icon constants and typed accessors', () {
    expect(IconlyLight.activity.codePoint, 0xe900);
    expect(IconlyBold.work.codePoint, 0xe963);
    expect(IconlyBroken.work.codePoint, 0xe963);
    expect(IconlyPlus.light().fingerprint, IconlyLight.fingerprint);
    expect(IconlyPlus.bold().creditCard, IconlyBold.creditCard);
    expect(IconlyPlus.broken().qrCode, IconlyBroken.qrCode);
    expect(IconlyPlus.light().heart, IconlyLight.heart);
    // Preserve the original non-BMP public codepoint; U+E915 is an alias.
    expect(IconlyLight.arrowUpSquare.codePoint, 0x1f405);
    expect(IconlyPlus.light().instagram, IconlyLight.instagram);
    expect(IconlyPlus.bold().facebook, IconlyBold.facebook);
    expect(IconlyPlus.broken().faceId, IconlyBroken.faceId);
  });
}

/// Minimal TrueType reader used to verify the bundled font assets, not at runtime.
final class _Font {
  _Font(Uint8List bytes) : data = ByteData.sublistView(bytes) {
    final count = data.getUint16(4);
    for (var i = 0; i < count; i++) {
      final offset = 12 + i * 16;
      final tag = String.fromCharCodes(bytes.sublist(offset, offset + 4));
      tables[tag] = data.getUint32(offset + 8);
    }
  }

  final ByteData data;
  final Map<String, int> tables = {};

  int glyphIndex(int cp) {
    final cmap = tables['cmap']!;
    final count = data.getUint16(cmap + 2);
    for (var i = 0; i < count; i++) {
      final sub = cmap + data.getUint32(cmap + 8 + i * 8);
      if (data.getUint16(sub) != 4) continue;
      final segments = data.getUint16(sub + 6) ~/ 2;
      for (var j = 0; j < segments; j++) {
        final end = data.getUint16(sub + 14 + j * 2);
        final start = data.getUint16(sub + 16 + segments * 2 + j * 2);
        if (cp < start || cp > end) continue;
        final delta = data.getInt16(sub + 16 + segments * 4 + j * 2);
        final rangePos = sub + 16 + segments * 6 + j * 2;
        final range = data.getUint16(rangePos);
        if (range == 0) return (cp + delta) & 0xffff;
        final glyph = data.getUint16(rangePos + range + (cp - start) * 2);
        return glyph == 0 ? 0 : (glyph + delta) & 0xffff;
      }
      return 0;
    }
    return 0;
  }

  bool hasOutline(int glyph) {
    final glyphCount = data.getUint16(tables['maxp']! + 4);
    if (glyph <= 0 || glyph >= glyphCount) return false;
    final short = data.getInt16(tables['head']! + 50) == 0;
    final loca = tables['loca']!;
    int offset(int index) => short
        ? data.getUint16(loca + index * 2) * 2
        : data.getUint32(loca + index * 4);
    final start = offset(glyph);
    final end = offset(glyph + 1);
    if (end - start < 10) return false;
    return data.getInt16(tables['glyf']! + start) != 0;
  }
}
