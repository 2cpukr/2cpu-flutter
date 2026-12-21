import 'package:flutter_test/flutter_test.dart';
import 'package:javaboard_app/javaboard_app.dart';

void main() {
  test('출시 빌드 기본 서버는 https', () {
    expect(serverAddressProblem('https://2cpu.kr', release: true), isNull);
    expect(serverAddressProblem('http://2cpu.kr', release: true), isNotNull);
  });
}
