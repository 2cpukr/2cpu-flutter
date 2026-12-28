import 'dart:convert';
import 'dart:io';

/// 만든 android·ios 폴더에 구글 애널리틱스 설정을 넣습니다: 광고 ID와 광고 기능을 빼고, 화면을 스스로 세는 것을 끄고,
/// 앱이 켜라고 할 때까지 모으지 않게 합니다. 안드로이드의 애널리틱스는 앱 번호를 리소스에서 읽으므로 push.json의 값을
/// 함께 적습니다. push.json이 없으면 번호만 빼고 넣습니다(애널리틱스는 꺼진 채). 폴더를 만들거나 push.json을 바꾼 뒤
/// 실행하고, 다시 실행해도 됩니다.
///
///     dart run tool/google_analytics.dart
void main() {
  final push = File('push.json');
  final values = push.existsSync()
      ? jsonDecode(push.readAsStringSync()) as Map<String, dynamic>
      : const <String, dynamic>{};
  final done = [
    if (Directory('android').existsSync()) '안드로이드',
    if (Directory('ios').existsSync()) 'iOS',
  ];
  if (done.isEmpty) {
    stderr.writeln('flutter create로 android·ios 폴더를 만든 뒤 실행하세요.');
    exitCode = 1;
    return;
  }
  if (done.contains('안드로이드')) {
    setUpAndroid(Directory('android/app/src/main'),
        values['FIREBASE_ANDROID_APP_ID'] as String? ?? '');
  }
  if (done.contains('iOS')) setUpIos(File('ios/Runner/Info.plist'));
  stdout.writeln('구글 애널리틱스 설정을 넣음: ${done.join(', ')}');
  if (values['FIREBASE_ANDROID_APP_ID'] == null) {
    stdout.writeln('push.json에 FIREBASE_ANDROID_APP_ID가 없어 안드로이드 앱은 보내지 않습니다.');
  }
}

const _begin = '<!-- 구글 애널리틱스: tool/google_analytics.dart -->';
const _end = '<!-- 구글 애널리틱스 끝 -->';

/// 광고에만 쓰는 권한.
const _adPermissions = [
  'com.google.android.gms.permission.AD_ID',
  'android.permission.ACCESS_ADSERVICES_AD_ID',
  'android.permission.ACCESS_ADSERVICES_ATTRIBUTION',
];

const _androidOff = [
  'firebase_analytics_collection_enabled',
  'google_analytics_automatic_screen_reporting_enabled',
  'google_analytics_adid_collection_enabled',
  'google_analytics_ssaid_collection_enabled',
  'google_analytics_default_allow_ad_storage',
  'google_analytics_default_allow_ad_user_data',
  'google_analytics_default_allow_ad_personalization_signals',
];

const _iosOff = [
  'FIREBASE_ANALYTICS_COLLECTION_ENABLED',
  'FirebaseAutomaticScreenReportingEnabled',
  'GOOGLE_ANALYTICS_IDFV_COLLECTION_ENABLED',
  'GOOGLE_ANALYTICS_DEFAULT_ALLOW_AD_STORAGE',
  'GOOGLE_ANALYTICS_DEFAULT_ALLOW_AD_USER_DATA',
  'GOOGLE_ANALYTICS_DEFAULT_ALLOW_AD_PERSONALIZATION_SIGNALS',
];

/// [main](android/app/src/main)의 매니페스트와 앱 번호 리소스. [appId]가 비었으면 번호를 두지 않습니다.
void setUpAndroid(Directory main, String appId) {
  final manifest = File('${main.path}/AndroidManifest.xml');
  var xml = _without(manifest.readAsStringSync());
  if (!xml.contains('xmlns:tools=')) {
    xml = xml.replaceFirst('<manifest ',
        '<manifest xmlns:tools="http://schemas.android.com/tools" ');
  }
  // Firebase는 앱이 스스로 켭니다. 번호 리소스를 보고 먼저 켜지면 서버에 묻기 전에 모으기 시작합니다.
  xml = _before(xml, '</application>', [
    for (final name in _androidOff)
      '<meta-data android:name="$name" android:value="false"/>',
    '<provider android:name="com.google.firebase.provider.FirebaseInitProvider" '
        'android:authorities="\${applicationId}.firebaseinitprovider" tools:node="remove"/>',
  ]);
  xml = _before(xml, '</manifest>', [
    for (final name in _adPermissions)
      '<uses-permission android:name="$name" tools:node="remove"/>',
  ]);
  manifest.writeAsStringSync(xml);

  final id = File('${main.path}/res/values/google_analytics.xml');
  if (appId.isEmpty) {
    if (id.existsSync()) id.deleteSync();
    return;
  }
  id
    ..parent.createSync(recursive: true)
    ..writeAsStringSync('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n'
        '    <string name="google_app_id" translatable="false">${const HtmlEscape().convert(appId)}</string>\n'
        '</resources>\n');
}

void setUpIos(File plist) => plist.writeAsStringSync(
        _before(_without(plist.readAsStringSync()), '</dict>', [
      for (final name in _iosOff) '<key>$name</key><false/>',
    ]));

/// 앞서 넣은 것을 뺍니다.
String _without(String xml) => xml.replaceAll(
    RegExp('[ \\t]*${RegExp.escape(_begin)}.*?${RegExp.escape(_end)}\\n',
        dotAll: true),
    '');

/// 마지막 [tag] 바로 위에 [lines]를 넣습니다.
String _before(String xml, String tag, List<String> lines) {
  final at = xml.lastIndexOf(tag);
  if (at < 0) throw FormatException('$tag가 없음');
  final line = xml.lastIndexOf('\n', at) + 1;
  return '${xml.substring(0, line)}'
      '${[_begin, ...lines, _end].map((l) => '    $l\n').join()}'
      '${xml.substring(line)}';
}
