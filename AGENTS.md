# AGENTS.md — 2cpu-flutter 작업 규칙

2CPU 앱 전용 저장소입니다. 앱 코어는 javaboard-flutter(`javaboard_app` 패키지, git 의존성 main)입니다.

## 0. 어디서 고치나
- **javaboard-flutter(코어)는 고치지 않습니다.** 2CPU 앱 이름·아이콘·서버 주소·테마·2cpu 전용 화면은 모두 이 저장소에서 만듭니다.
- 필요한 확장 지점이 코어(`JavaboardConfig`)에 없으면, 코어 화면을 이 저장소에 복사하지 말고 멈추고 사용자에게 알립니다(모든 사이트에 쓸모 있는 확장 지점을 javaboard-flutter에 따로 제안).

- **앱은 회원 기능만** 둡니다. 관리자 화면·관리 버튼은 넣지 않고 관리는 웹 관리자 화면에서 합니다(작은 화면이 어지러워지지 않게). 꼭 필요한 관리 동작이 생기면 코어 javaboard-flutter에 그것만 작게 더합니다(이 저장소에 관리 화면을 만들지 않음).

## 1. 무엇을 어디에
- 설정: `lib/twocpu_config.dart`(비밀값 금지). 앱 시작: `lib/main.dart`(`runJavaboard(twocpuConfig)`).
- 2cpu 전용 화면: `lib/screens/`, `menus`에 연결. 서버는 `session.api`로.
- 아이콘: `assets/icon/`(`dart run icons_launcher:create`). 패키지 ID: `kr.twocpu`(`flutter create --org`).
- 코어 공개 API는 `package:javaboard_app/javaboard_app.dart`만 씁니다.

## 2. 지킬 규칙
- 화면 모양(색, 크기, 배치)을 바꿀 때는 먼저 시안(캡처)을 보여 주고 승인을 받습니다.
- 운영에 필요한 최소한의 정보만 수집합니다.
- 출시 빌드는 https 서버 주소만 씁니다.
- 앱을 새로 낼 때마다 `dart run javaboard_app:bump_version`으로 버전을 올립니다(README "새 버전 내기").
- `pubspec.lock`은 커밋합니다. 코어 업데이트는 `flutter pub upgrade javaboard_app` 뒤 lock 커밋.
- 확인: `flutter analyze --no-fatal-infos`, `flutter test`. 테스트는 분류 폴더(`test/feature`·`screen`·`security`, 필요하면 `performance`·`data`)에 두고, 작업하면 걸리는 분류마다 개선할 점이 있는지 봅니다. PR의 검사가 모두 통과해야 머지합니다.
