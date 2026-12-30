import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:javaboard_app/javaboard_app.dart';
import 'package:twocpu_app/twocpu_config.dart';

void main() {
  testWidgets('첫 화면: 2CPU 색의 글자 대비가 충분하고 버튼에 이름이 있다', (tester) async {
    final handle = tester.ensureSemantics();
    const article = {
      'id': 1,
      'title': '글 제목',
      'author': '글쓴이',
      'date': '12-21',
      'comments': 3
    };
    final session = Session(ApiClient(
      baseUrl: 'http://server',
      client: MockClient((req) async => http.Response.bytes(
          utf8.encode(jsonEncode(switch (req.url.path) {
            '/api/v1/home' => {
                'recent': [
                  {
                    'boardCode': 'free',
                    'boardName': '자유게시판',
                    'article': article
                  }
                ],
              },
            '/api/v1/boards' => [],
            _ => {},
          })),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'})),
    ));
    await tester
        .pumpWidget(JavaboardApp(session: session, config: twocpuConfig));
    await tester.pumpAndSettle();
    // 제목 뒤에 댓글 수가 붙습니다.
    expect(find.textContaining('글 제목'), findsOneWidget);
    expect(find.text('[3]'), findsOneWidget);
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
  });
}
