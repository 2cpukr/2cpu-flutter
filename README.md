# 2cpu-flutter

2CPU 커뮤니티 모바일 앱입니다. 앱 코어 [javaboard-flutter](https://github.com/2cpukr/javaboard-flutter)를 가져다 쓰고, 이 저장소에는 2CPU에만 해당하는 것(앱 이름·아이콘·패키지 ID·서버 주소·2cpu 전용 화면)만 둡니다. 웹의 javaboard와 2cpu-custom 관계와 같습니다.

**자기 사이트 앱을 만들고 싶다면** 이 저장소를 fork해서 `lib/twocpu_config.dart`(이름·서버 주소·테마·메뉴), `assets/icon/`, 아래 `--org`만 바꾸면 됩니다. 코어(javaboard-flutter)는 고치지 않고 업데이트만 받습니다.

앱에는 회원 기능만 있습니다. 관리(공지 지정, 글·댓글 정리, 신고 처리, 회원·설정 관리)는 웹 관리자 화면에서 합니다.

## 처음 실행하기

윈도 11에서 Flutter·Android Studio를 처음 깐다면 [javaboard-flutter README "처음 실행하기"](https://github.com/2cpukr/javaboard-flutter#처음-실행하기-윈도-11-안드로이드)의 **1~3단계**를 먼저 따라 합니다(Git·Flutter 깔기, 안드로이드 SDK와 라이선스, `flutter doctor` 확인). 그다음 이 저장소를 받아 그 폴더에서 아래를 실행합니다. 안드로이드/iOS 폴더는 처음 한 번만 만듭니다.

```bash
git clone https://github.com/2cpukr/2cpu-flutter.git
cd 2cpu-flutter
flutter create --org kr.twocpu --project-name twocpu_app --platforms android,ios .
flutter pub get
dart run icons_launcher:create
dart run javaboard_app:start_screen           # 켜는 동안의 화면을 앱 바탕색으로(pubspec.yaml의 start_screen_color)
dart run tool/google_analytics.dart          # 광고 ID 권한을 빼고 구글 애널리틱스 설정을 넣음
flutter run                                  # 개발: 에뮬레이터에서 본 PC의 localhost:8080
flutter build apk --release                  # 출시: https://2cpu.kr
```

SNS 로그인을 쓰려면 브라우저가 앱으로 돌아올 주소(`javaboard://auth`, 서버 설정 `app.sign_in_callback`)를 만든 안드로이드·iOS 폴더에 등록합니다. 방법은 javaboard-flutter README "처음 실행하기"에 있습니다.

푸시 알림을 쓰려면 이 폴더에 `push.json`(git 제외)을 만들고 앱을 만들 때 `--dart-define-from-file=push.json`을 붙입니다. 넣을 값과 Firebase 준비는 [javaboard-flutter README "푸시 알림 켜기"](https://github.com/2cpukr/javaboard-flutter#푸시-알림-켜기)에 있습니다. 넣지 않으면 푸시 없이 그대로 동작합니다.

## 구글 애널리틱스

앱에서 연 첫 화면, 글 목록, 글 보기를 구글로 보냅니다(`lib/google_analytics.dart`). 비밀글·마이페이지·쪽지 등은 보내지 않고, 회원 번호·닉네임은 보내지 않으며, 광고 ID와 광고 기능은 뺍니다. `push.json`을 넣어 만든 앱에서만 되고, 웹 관리자 사이트 설정의 `analytics.app_enabled`를 켜야 보냅니다(처음에는 꺼짐, 서버 javaboard 0.6.42부터).

1. Firebase 콘솔 > 프로젝트 설정 > 통합 > **Google 애널리틱스**에서 사용 설정합니다.
2. 애널리틱스 관리 > 데이터 수집에서 **Google 신호 데이터**는 끈 채로 둡니다.
3. `push.json`을 만들거나 바꾸면 `dart run tool/google_analytics.dart`를 다시 실행합니다. 안드로이드·iOS 폴더를 새로 만들었을 때도 꼭 실행합니다. **빼먹으면 앱에 광고 ID 권한이 붙어** 스토어에 적은 내용과 달라집니다. `push.json`이 없어도 실행합니다.
4. iOS는 광고 ID 부분을 빼고 만듭니다(Mac에서): `FIREBASE_ANALYTICS_WITHOUT_ADID=true flutter build ipa --release --dart-define-from-file=push.json`
5. 앱을 낸 뒤 관리자가 `analytics.app_enabled`를 켜고, 앱을 다시 켜서 글을 몇 개 봅니다. Firebase의 **DebugView**에서 바로 보려면 폰을 PC에 연결하고 `adb shell setprop debug.firebase.analytics.app kr.twocpu.twocpu_app`을 실행합니다(끝나면 `.none.`으로).

스토어에 앱을 낼 때 적을 것(구글이 모으는 것: [안드로이드](https://support.google.com/analytics/answer/11582702), [iOS](https://support.google.com/analytics/answer/10285841)):

| 스토어 | 적을 것 |
| --- | --- |
| Play 데이터 보안 | 수집함: 앱 활동(앱 상호작용), 기기 또는 기타 ID(앱 설치 식별값), 대략적인 위치(구글이 IP로 짐작하는 지역). 목적: 분석. 전송 중 암호화함 |
| Play 광고 ID | 사용 안 함 |
| App Store 앱 개인정보 | 사용 데이터(제품 상호작용), 식별자(기기 ID), 대략적인 위치. 목적: 분석. 사용자와 연결되지 않음, 추적에 쓰지 않음(추적 허용을 묻는 창 없음) |

푸시와 로그인처럼 다른 기능이 모으는 것은 따로 적습니다. 개인정보처리방침에 적을 글은 [javaboard 견본](https://github.com/2cpukr/javaboard/blob/main/docs/policies/privacy.md)의 6·7·10항에 있습니다.

## 서버 주소

서버 주소는 `--dart-define=API_BASE_URL=https://...`로 바꿀 수 있습니다. 출시 빌드는 https 주소만 씁니다. 개발할 때 http 서버에서 웹편집기까지 열려면 javaboard-flutter README "4단계: 앱 띄우기"의 안드로이드 설정을 더합니다.

## 코어 업데이트 받기

코어는 버전을 고정하지 않고 javaboard-flutter의 main을 씁니다(`pubspec.yaml`). 받은 코어 커밋은 `pubspec.lock`에 적히므로, 업데이트할 때만 아래를 돌리고 `pubspec.lock`을 커밋합니다.

```bash
flutter pub upgrade javaboard_app
```

## 출시 준비하기

Play 스토어에 처음 내기 전에 서명 키를 한 번 만들고 안드로이드 폴더에 넣습니다. 새로 만든 폴더는 시험용 키로 서명하고, 스토어는 그런 앱을 받지 않습니다. 방법은 [javaboard-flutter README "출시 준비하기"](https://github.com/2cpukr/javaboard-flutter#출시-준비하기-안드로이드-서명)에 있습니다(2CPU는 서버 주소가 설정에 있어 `--dart-define`은 빼도 됨). 키 파일과 `key.properties`는 git에 올리지 않습니다.

앱을 낸 뒤 웹 관리자 환경설정 "앱"의 안드로이드 앱 패키지 이름에 `kr.twocpu.twocpu_app`(`android/app/build.gradle.kts`의 `applicationId`)을 적습니다. SNS 로그인을 마친 브라우저가 우리 앱만 엽니다.

## 새 버전 내기

앱을 낼 때마다 버전을 올립니다. 버전은 `pubspec.yaml`에만 있고, 앱은 설치된 자기 버전을 서버에 알립니다(코어 버전이 아님). 코어만 업데이트해 다시 낼 때도 올립니다.

```bash
dart run javaboard_app:bump_version          # 끝자리를 하나 올림(1.0.0처럼 적으면 그 버전으로)
git commit -am "2CPU 앱 새 버전"
flutter build appbundle --release            # 안드로이드(Play 스토어)
flutter build ipa --release                  # iOS(Mac에서)
```

옛 앱을 막는 최소 버전은 안드로이드와 iOS를 따로 정합니다. 언제 올리는지는 [javaboard-flutter README "새 버전 내기"](https://github.com/2cpukr/javaboard-flutter#새-버전-내기)에 있습니다.

## 2cpu 전용 화면 더하기

`lib/screens/`에 화면을 만들고 `lib/twocpu_config.dart`의 `menus`에 더합니다. 화면은 `session.api`로 서버 API를 씁니다. 코어에 필요한 확장 지점이 없으면 이 저장소에서 코어를 흉내 내지 말고 javaboard-flutter의 `JavaboardConfig`에 확장 지점을 먼저 더합니다.

```dart
JavaboardMenu(
  label: '2CPU 안내',
  icon: Icons.info_outline,
  builder: (context, session) => TwocpuInfoScreen(session: session),
)
```

## 로컬에서 코어와 함께 고치기

옆 폴더에 javaboard-flutter를 받아 두고 `pubspec_overrides.yaml`(git 제외)을 만들면 그 폴더를 씁니다.

```yaml
dependency_overrides:
  javaboard_app:
    path: ../javaboard-flutter
```

## 테스트

PR과 main마다 GitHub이 코드 검사, 분류별 테스트, 가상 폰 테스트를 돌립니다. 방법은 코어와 함께 씁니다([javaboard-flutter README "테스트"](https://github.com/2cpukr/javaboard-flutter#테스트)). 이 저장소에는 2CPU 앱에만 해당하는 것만 둡니다.

- `test/feature` 기능: 2CPU 이름과 설정으로 켜지는지
- `test/screen` 화면: 2CPU 색의 글자 대비, 버튼 이름
- `test/security` 보안: 출시 주소가 https인지, 구글 애널리틱스에 광고 권한과 회원 정보가 없는지
- `integration_test` 가상 안드로이드 폰에서 앱을 켜고 진짜 서버의 게시판을 엶. 코어만 올리는 PR(`pubspec.lock`의 코어만 바뀜)에서는 건너뛰고 머지한 뒤 main에서 돌림

성능과 데이터는 이 저장소에 따로 볼 것이 없어 코어에서만 봅니다. 새로 필요하면 `test/performance`·`test/data`를 만들고 `.github/workflows/tests.yml`의 `categories`에 더합니다.

```bash
flutter analyze --no-fatal-infos
flutter test
```
