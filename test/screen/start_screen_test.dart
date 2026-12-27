import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:twocpu_app/twocpu_config.dart';

void main() {
  test('켜는 동안의 화면 색(pubspec.yaml)은 앱의 바탕색과 같다', () {
    final background = twocpuConfig.themeOrDefault.scaffoldBackgroundColor;
    final hex = background.toARGB32().toRadixString(16).substring(2);
    expect(File('pubspec.yaml').readAsStringSync(),
        contains('start_screen_color: "#${hex.toUpperCase()}"'));
  });
}
