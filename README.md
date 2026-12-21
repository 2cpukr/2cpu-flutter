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
dart run flutter_launcher_icons
flutter run                                  # 개발: 에뮬레이터에서 본 PC의 localhost:8080
flutter build apk --release                  # 출시: https://2cpu.kr
```

SNS 로그인을 쓰려면 브라우저가 앱으로 돌아올 주소(`javaboard://auth`, 서버 설정 `app.sign_in_callback`)를 만든 안드로이드·iOS 폴더에 등록합니다. 방법은 javaboard-flutter README "처음 실행하기"에 있습니다.

서버 주소는 `--dart-define=API_BASE_URL=https://...`로 바꿀 수 있습니다. 출시 빌드는 https 주소만 씁니다.

## 코어 업데이트 받기

코어는 버전을 고정하지 않고 javaboard-flutter의 main을 씁니다(`pubspec.yaml`). 받은 코어 커밋은 `pubspec.lock`에 적히므로, 업데이트할 때만 아래를 돌리고 `pubspec.lock`을 커밋합니다.

```bash
flutter pub upgrade javaboard_app
```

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

```bash
flutter test
```
