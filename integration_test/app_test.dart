import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:javaboard_app/javaboard_app.dart';
import 'package:twocpu_app/main.dart' as app;
import 'package:twocpu_app/twocpu_config.dart';

/// 가상 안드로이드 폰에서 2CPU 앱을 켜고 진짜 javaboard 서버에 붙습니다. 글쓰기 같은 자세한 것은
/// 코어 javaboard-flutter의 가상 폰 테스트가 봅니다.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('2CPU 앱이 켜지고, 로그인 화면이 열리고, 서버의 게시판이 보인다', (tester) async {
    // 서버에 닿는지 먼저 봅니다(앱이 안 되는 것과 서버가 꺼진 것을 가리게).
    await ApiClient(baseUrl: twocpuApiBaseUrl).get('/api/v1/app');

    await app.main();
    await tester.see(find.text('2CPU'));
    await tester.tapOn(find.byTooltip('마이페이지'));
    await tester.tapOn(find.widgetWithText(FilledButton, '로그인'));
    await tester.see(find.text('회원가입'));
    await tester.tapOn(find.byType(BackButton));
    await tester.tapOn(find.byTooltip('게시판'));
    await tester.tapOn(find.text('앱 시험 게시판'));
    await tester.see(find.text('글이 없습니다.'));
  });
}

extension on WidgetTester {
  /// 서버 답과 화면 전환을 30초까지 기다립니다.
  Future<void> see(Finder finder) async {
    final end = DateTime.now().add(const Duration(seconds: 30));
    while (finder.evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) fail('없음: $finder');
      await pump(const Duration(milliseconds: 100));
    }
    await pump(const Duration(milliseconds: 600));
  }

  Future<void> tapOn(Finder finder) async {
    await see(finder);
    await tap(finder.first);
    await pump(const Duration(milliseconds: 600));
  }
}
