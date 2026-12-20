import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:javaboard_app/javaboard_app.dart';
import 'package:twocpu_app/twocpu_config.dart';

void main() {
  testWidgets('2CPU 앱 첫 화면', (tester) async {
    final session = Session(ApiClient(
      baseUrl: 'http://server',
      client: MockClient((_) async => http.Response.bytes(
          utf8.encode('[]'), 200,
          headers: {'content-type': 'application/json; charset=utf-8'})),
    ));
    await tester
        .pumpWidget(JavaboardApp(session: session, config: twocpuConfig));
    expect(find.text('2CPU'), findsOneWidget);
  });

  test('출시 빌드 기본 서버는 https', () {
    expect(serverAddressProblem('https://2cpu.kr', release: true), isNull);
  });
}
