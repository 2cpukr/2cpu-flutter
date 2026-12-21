import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// 이 파일 이름은 바꾸지 않습니다: 없으면 `flutter create`가 견본 테스트를 여기에 만듭니다.
void main() {
  test('테스트 폴더마다 GitHub 검사가 있다(.github/workflows/tests.yml의 categories)', () {
    final workflow = File('.github/workflows/tests.yml').readAsStringSync();
    for (final file in Directory('test').listSync(recursive: true)) {
      final path = file.path.replaceAll(r'\', '/');
      if (!path.endsWith('_test.dart') || path == 'test/widget_test.dart') {
        continue;
      }
      expect(workflow, contains('"${path.split('/')[1]}"'), reason: path);
    }
  });
}
