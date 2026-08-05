# 루틴로그 (RoutineLog)

반복되는 일상 행동을 기록하고, 그 기록을 바탕으로 "언제·어디서 하면 가장 잘 되는지" 확률을 계산해주는 Flutter 앱.

첫 번째 활동 유형은 **지하철 통근**이다. 호선·칸 번호·문 번호·행선지·탑승역과 착석 여부를 기록해두면, 요일/시간대/칸/문 조합별 착석 확률과 "가장 잘 앉는 조합" 랭킹을 보여준다.

## 핵심 개념

- **폴더(Folder)** — 사용자가 만드는 기록 묶음 (예: "출근", "퇴근"). 각 폴더는 활동 유형 하나를 가리킨다.
- **활동 유형(ActivityType)** — 반복 행동 하나의 정의(필드 스키마 + 결과값 필드). 지하철 외 다른 반복 행동을 추가하려면 `ActivityType`을 구현해 `activity_type_registry.dart`에 등록하기만 하면 된다 — 기록 폼, 통계 필터, 통계 엔진은 모두 이 스키마를 그대로 재사용해 새 UI 코드를 짤 필요가 없다.
- **기록(ActivityRecord)** — 폴더 안에 쌓이는 개별 기록 한 건. 활동 유형별로 다른 속성은 `fields`라는 유연한 맵에 담기고, 요일/시간대는 저장하지 않고 `timestamp`에서 그때그때 파생시킨다.
- **통계 엔진(StatsEngine)** — 조건별 확률 계산, 조합별 랭킹, "베스트 패턴"(가장 표본이 큰 착석 조합과 그 안의 세부 분포)을 계산하는 순수 함수 모음. 특정 활동 유형에 종속되지 않는다.

## 프로젝트 구조

```
lib/
  activity_types/        # 활동 유형 정의 (현재: 지하철)
  core/                  # 라우터, 테마, 공용 위젯/유틸
  features/
    auth/                # 로그인 (Google 사인인, Fake 구현 포함)
    folders/             # 폴더 목록/생성/상세
    activity_log/        # 기록 입력 폼, 기록 목록
    stats/                # 확률 계산, 랭킹, 베스트 패턴 UI
    settings/            # 이용약관/개인정보처리방침 등
    splash/
  app.dart
  main.dart
```

기능별로 `domain`(모델) / `data`(레포지토리) / `application`(Riverpod 프로바이더·컨트롤러) / `presentation`(화면·위젯) 레이어로 나뉘어 있다. 각 레포지토리는 실제 백엔드 연동 전까지 `Fake*Repository`로 대체되어 있어 앱 전체를 로컬에서 실행/테스트할 수 있다.

## 기술 스택

- **State management**: [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) + `riverpod_generator` (코드 생성 기반)
- **Navigation**: [go_router](https://pub.dev/packages/go_router)
- **Model**: [freezed](https://pub.dev/packages/freezed) (불변 모델) + [json_serializable](https://pub.dev/packages/json_serializable) (JSON 직렬화)
- **Chart**: [fl_chart](https://pub.dev/packages/fl_chart) (요일별 확률 차트)
- **UI**: Material + Cupertino 위젯 혼용, [google_fonts](https://pub.dev/packages/google_fonts)(Inter)

## 시작하기

```bash
flutter pub get

# freezed / riverpod / json_serializable 코드 생성
dart run build_runner build --delete-conflicting-outputs

flutter run
```

### 테스트

```bash
flutter test
```

### 앱 아이콘 / 스플래시 재생성

`assets/icon/app_icon.png`, `app_icon_foreground.png` 변경 후:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## 새 활동 유형 추가하기

1. `lib/activity_types/<new_type>/` 아래에 `ActivityType`을 구현한 클래스를 작성한다 (`fieldSchema`, `outcomeFieldKey`, `defaultFieldValues` 정의).
2. `lib/activity_types/activity_type_registry.dart`의 목록에 추가한다.
3. 끝 — 기록 입력 폼, 통계 필터, 랭킹/베스트 패턴 계산은 스키마를 그대로 읽어 자동으로 동작한다.
