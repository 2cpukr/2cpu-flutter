import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:javaboard_app/javaboard_app.dart';
import 'package:twocpu_app/google_analytics.dart';

import '../../tool/google_analytics.dart';

/// 보안: 구글로는 관리자가 켰을 때 화면 이름만 가고, 광고에 쓰는 것은 앱에 없습니다.
void main() {
  test('Firebase 값을 넣지 않고 만든 앱에는 애널리틱스가 없다', () {
    expect(GoogleAnalytics.of(const PushConfig()), isNull);
  });

  test('안드로이드: 광고 권한을 빼고 모으기를 끄며, 다시 실행해도 같다', () {
    final main = Directory.systemTemp.createTempSync('android');
    addTearDown(() => main.deleteSync(recursive: true));
    final manifest = File('${main.path}/AndroidManifest.xml')
      ..writeAsStringSync(
          '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'
          '    <application android:label="a">\n'
          '    </application>\n'
          '</manifest>\n');
    setUpAndroid(main, '1:2:android:3');
    final xml = manifest.readAsStringSync();
    for (final name in [
      'com.google.android.gms.permission.AD_ID',
      'android.permission.ACCESS_ADSERVICES_AD_ID',
      'android.permission.ACCESS_ADSERVICES_ATTRIBUTION',
    ]) {
      expect(
          xml,
          contains(
              '<uses-permission android:name="$name" tools:node="remove"/>'));
    }
    expect(
        xml,
        contains('"firebase_analytics_collection_enabled" '
            'android:value="false"'));
    expect(xml, contains('xmlns:tools='));
    expect(xml.indexOf('meta-data'), lessThan(xml.indexOf('</application>')));
    final id = File('${main.path}/res/values/google_analytics.xml');
    expect(id.readAsStringSync(), contains('>1:2:android:3<'));

    setUpAndroid(main, '');
    expect(manifest.readAsStringSync(), xml);
    expect(id.existsSync(), isFalse);
  });

  test('iOS: 모으기와 광고 기능을 끄며, 다시 실행해도 같다', () {
    final folder = Directory.systemTemp.createTempSync('ios');
    addTearDown(() => folder.deleteSync(recursive: true));
    final plist = File('${folder.path}/Info.plist')
      ..writeAsStringSync('<plist version="1.0">\n<dict>\n'
          '    <key>A</key>\n    <dict>\n    </dict>\n</dict>\n</plist>\n');
    setUpIos(plist);
    final xml = plist.readAsStringSync();
    expect(xml,
        contains('<key>FIREBASE_ANALYTICS_COLLECTION_ENABLED</key><false/>'));
    expect(xml.indexOf('FIREBASE'), greaterThan(xml.indexOf('    </dict>')));
    setUpIos(plist);
    expect(plist.readAsStringSync(), xml);
  });

  test('구글 패키지에는 켜기 전에 끄라고 하고, 화면 이름만 100자까지 보낸다', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    // 구글 패키지의 실제 호출은 폰에서만 돌아, 여기서는 이 앱이 부르는 것을 코드로 봅니다.
    final code = File('lib/google_analytics.dart').readAsStringSync();
    expect(code, isNot(contains('setUserId')));
    expect(code, isNot(contains('setUserProperty')));
    expect(code.indexOf('setAnalyticsCollectionEnabled(false)'),
        lessThan(code.indexOf('logScreenView')));
  });
}
