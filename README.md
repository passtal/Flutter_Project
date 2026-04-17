# 2048 퍼즐 게임

Flutter 기반 모바일 2048 퍼즐 게임 어플리케이션입니다.

## 게임 소개

4×4 격자 위에서 같은 숫자의 타일을 합쳐 **2048**을 만드는 퍼즐 게임입니다.

### 플레이 방법

1. 화면을 **상/하/좌/우로 스와이프**하여 타일을 이동합니다.
2. 같은 숫자의 타일이 만나면 **하나로 합쳐지며** 점수가 올라갑니다.
3. **2048 타일**을 만들면 승리합니다!
4. 더 이상 이동할 수 없으면 게임 오버입니다.

## 주요 기능

- 스와이프 제스처를 통한 직관적인 조작
- 현재 점수 및 최고 점수 표시
- 최고 점수 로컬 저장 (앱 종료 후에도 유지)
- 2048 달성 시 축하 팝업
- 게임 오버 시 재시작 팝업
- Material 3 디자인 적용

## 프로젝트 구조

```
lib/
├── main.dart                 # 앱 진입점
├── models/
│   └── board.dart            # 게임 보드 로직 (이동, 병합, 점수)
├── screens/
│   └── game_screen.dart      # 메인 게임 화면
├── widgets/
│   ├── game_board.dart       # 4×4 그리드 보드 위젯
│   ├── game_tile.dart        # 개별 타일 위젯
│   └── score_display.dart    # 점수 표시 위젯
└── utils/
    └── tile_colors.dart      # 타일 색상 매핑
```

## 사용 기술

- **Flutter** (Dart)
- **shared_preferences** - 최고 점수 로컬 저장

## 실행 방법

```bash
# 의존성 설치
flutter pub get

# 앱 실행
flutter run

# APK 빌드
flutter build apk
```

## 개발 환경

- Flutter SDK
- Android Studio 또는 VS Code
- Android/iOS 에뮬레이터 또는 실제 기기
