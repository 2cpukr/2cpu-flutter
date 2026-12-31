import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:twocpu_app/twocpu_config.dart';

void main() {
  testWidgets('짧은 알림은 웹 2cpu처럼 바탕색에 남색 테두리이고 글자가 잘 보인다', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(
        theme: twocpuConfig.themeOrDefault,
        home: const Scaffold(body: SizedBox.expand())));
    ScaffoldMessenger.of(tester.element(find.byType(SizedBox).first))
        .showSnackBar(const SnackBar(content: Text('복사했습니다.')));
    await tester.pumpAndSettle();
    final box = tester.widget<Material>(find
        .descendant(of: find.byType(SnackBar), matching: find.byType(Material))
        .first);
    expect(box.color, const Color(0xFFF5F7FA));
    expect((box.shape! as RoundedRectangleBorder).side.color,
        const Color(0xFF22345F));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });
}
