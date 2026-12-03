import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('both brand assets are bundled for Image.asset', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();

    expect(pubspec, contains('assets/images/Logo.png'));
    expect(pubspec, contains('assets/images/LogoAnimation.webp'));
    expect(File('assets/images/Logo.png').existsSync(), isTrue);
    expect(File('assets/images/LogoAnimation.webp').existsSync(), isTrue);
  });

  test('the launcher icon has a PNG at every Android mipmap density', () {
    const densities = <String, int>{
      'mdpi': 48,
      'hdpi': 72,
      'xhdpi': 96,
      'xxhdpi': 144,
      'xxxhdpi': 192,
    };

    for (final entry in densities.entries) {
      final file = File(
        'android/app/src/main/res/mipmap-${entry.key}/ic_launcher.png',
      );
      expect(file.existsSync(), isTrue, reason: '${entry.key} icon is missing');

      final bytes = file.readAsBytesSync();
      expect(
        bytes.sublist(1, 4),
        equals(<int>[0x50, 0x4e, 0x47]),
        reason: '${entry.key} icon is not a PNG',
      );
      final header = ByteData.sublistView(bytes);
      expect(header.getUint32(16), entry.value, reason: '${entry.key} width');
      expect(header.getUint32(20), entry.value, reason: '${entry.key} height');
    }
  });

  test('the Android manifest keeps pointing at the launcher mipmap', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();

    expect(manifest, contains('android:icon="@mipmap/ic_launcher"'));
  });
}
