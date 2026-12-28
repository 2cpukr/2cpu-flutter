import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:javaboard_app/javaboard_app.dart';

/// 연 화면(첫 화면, 글 목록, 글 보기)을 구글 애널리틱스로 보냅니다. 푸시와 같은 Firebase 값(push.json)을 넣어 만들고,
/// 관리자가 웹의 사이트 설정에서 켠 때만 보냅니다. 회원 번호·닉네임은 보내지 않고, 광고에 쓰는 것은 모두 끕니다.
class GoogleAnalytics implements ScreenAnalytics {
  GoogleAnalytics._(this._options);

  /// Firebase 값을 넣지 않고 만든 앱이면 null(애널리틱스 없음).
  static GoogleAnalytics? of(PushConfig config) {
    final options = firebaseOptions(config);
    return options == null ? null : GoogleAnalytics._(options);
  }

  final FirebaseOptions _options;

  FirebaseAnalytics get _google => FirebaseAnalytics.instance;

  @override
  Future<void> start() async {
    await startFirebase(_options);
    // 켜고 끈 것은 폰에 남으므로, 지난번에 켜져 있었어도 서버에 다시 물을 때까지 끕니다.
    await _google.setAnalyticsCollectionEnabled(false);
    await _google.setConsent(
        adStorageConsentGranted: false,
        adUserDataConsentGranted: false,
        adPersonalizationSignalsConsentGranted: false);
  }

  @override
  Future<void> turn({required bool on}) =>
      _google.setAnalyticsCollectionEnabled(on);

  @override
  Future<void> show(CountedScreen screen, String title) =>
      _google.logScreenView(screenClass: screen.name, screenName: _cut(title));

  /// 구글이 받는 값은 100자까지입니다.
  static String _cut(String title) => title.runes.length <= 100
      ? title
      : String.fromCharCodes(title.runes.take(100));
}
