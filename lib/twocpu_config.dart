import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:javaboard_app/javaboard_app.dart';

/// 2CPU 서버 주소. 빌드할 때 --dart-define=API_BASE_URL=... 로 바꿀 수 있습니다.
/// 개발 빌드는 안드로이드 에뮬레이터에서 본 PC의 localhost가 기본입니다.
const twocpuApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: kReleaseMode ? 'https://2cpu.kr' : 'http://10.0.2.2:8080',
);

/// 2cpu 로고 글자의 파란색(웹 사이트 테마의 대표 색과 같음).
const twocpuBlue = Color(0xFF2E66D0);

/// 2CPU 앱 설정. 2cpu 전용 화면은 lib/screens/에 만들고 menus에 더합니다.
final twocpuConfig = JavaboardConfig(
  appName: '2CPU',
  apiBaseUrl: twocpuApiBaseUrl,
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: twocpuBlue,
      primary: twocpuBlue,
    ),
    useMaterial3: true,
  ),
);
