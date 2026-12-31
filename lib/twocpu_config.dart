import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:javaboard_app/javaboard_app.dart';

import 'google_analytics.dart';

/// 2CPU 서버 주소. 빌드할 때 --dart-define=API_BASE_URL=... 로 바꿀 수 있습니다.
/// 개발 빌드는 안드로이드 에뮬레이터에서 본 PC의 localhost가 기본입니다.
const twocpuApiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: kReleaseMode ? 'https://2cpu.kr' : 'http://10.0.2.2:8080',
);

/// 옛 2cpu.co.kr의 파란색(#336699). 색 단계를 만드는 바탕입니다.
const twocpuBlue = Color(0xFF336699);

/// 앱의 대표 색: 옛 2cpu 파란색을 조금 밝고 흐리게 한 것(눈이 편하게).
const twocpuSoftBlue = Color(0xFF4A78A8);

/// 짧은 알림의 색: 웹 2cpu의 상자와 같은 바탕에 로고의 남색 테두리(2cpu-custom custom.css의 `.site-toast`).
const _noticePaper = Color(0xFFF5F7FA);
const _noticeInk = Color(0xFF1A2333);
const _navy = Color(0xFF22345F);

/// 2CPU 앱 설정. 2cpu 전용 화면은 lib/screens/에 만들고 menus에 더합니다.
final twocpuConfig = JavaboardConfig(
  appName: '2CPU',
  apiBaseUrl: twocpuApiBaseUrl,
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: twocpuBlue,
      primary: twocpuSoftBlue,
    ),
    useMaterial3: true,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: _noticePaper,
      contentTextStyle:
          const TextStyle(color: _noticeInk, fontSize: 14, height: 1.5),
      actionTextColor: _navy,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: _navy),
        borderRadius: BorderRadius.circular(4),
      ),
    ),
  ),
  analytics: GoogleAnalytics.of(const PushConfig()),
);
