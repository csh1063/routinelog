import 'package:flutter/widgets.dart';

/// 하나의 기록 필드가 어떤 입력 UI로 그려져야 하는지를 나타낸다.
enum FieldType {
  /// 자유 텍스트
  text,

  /// 정수 (예: 칸 번호, 문 번호)
  integer,

  /// 실수
  decimal,

  /// 참/거짓 (예: 착석 여부)
  boolean,

  /// 옵션 목록 중 하나 선택 (커스텀 입력 허용 가능)
  singleSelect,
}

class FieldOption {
  const FieldOption(this.value, this.label);

  final String value;
  final String label;
}

/// 활동 유형(ActivityType)이 갖는 필드 하나의 정의.
///
/// 로그 입력 폼과 통계 필터 UI가 모두 이 스키마 하나로 제네릭하게 렌더링된다 —
/// 새로운 활동 유형을 추가할 때 UI 코드를 새로 작성할 필요가 없다.
class ActivityFieldSchema {
  const ActivityFieldSchema({
    required this.key,
    required this.label,
    required this.type,
    this.options = const [],
    this.allowCustomValue = false,
    this.min,
    this.max,
    this.isOutcomeField = false,
    this.visibleOnlyWhenOutcomeTrue = false,
    this.includeInRanking = true,
    this.includeInBestPattern = true,
    this.optionsDependOnFieldKey,
    this.optionsByDependencyValue,
  });

  /// [ActivityRecord.fields] 맵에서 이 필드를 찾을 때 쓰는 키.
  final String key;

  /// 화면에 보여줄 라벨 (예: "호선", "칸 번호").
  final String label;

  final FieldType type;

  /// [FieldType.singleSelect]일 때 보여줄 선택지.
  final List<FieldOption> options;

  /// [FieldType.singleSelect]에서 목록에 없는 값을 직접 입력하도록 허용할지 여부.
  final bool allowCustomValue;

  /// [FieldType.integer]/[FieldType.decimal]의 입력 UI 힌트(스테퍼 범위). 값 검증에는 쓰지 않는다.
  final num? min;
  final num? max;

  /// 이 필드가 통계에서 예측하려는 결과값(예: 착석 여부)인지 여부.
  /// 활동 유형당 정확히 하나의 필드만 true여야 한다.
  final bool isOutcomeField;

  /// true면 결과값 필드가 true일 때만 입력 폼에 보여준다.
  /// 예: "앉은 역"은 착석 여부가 true일 때만 물어보면 된다.
  final bool visibleOnlyWhenOutcomeTrue;

  /// "어디서/언제 타면 좋을까" 같은 조합 랭킹에 이 필드를 조건으로 포함시킬지 여부.
  /// 통근 방향·탑승역처럼 한 폴더 안에서 거의 고정값인 필드까지 랭킹에 섞으면
  /// 표본이 과하게 쪼개지므로 false로 두고, 그 필드는 별도 통계로 따로 보여준다.
  final bool includeInRanking;

  /// "베스트" 패턴(가장 큰 착석 조합 + 그 안에서의 역별 분포)을 구할 때 이 필드를
  /// 조합 키에 포함시킬지 여부. 탑승역처럼 폴더 안에서 사실상 고정값인 필드는
  /// 빼도 되지만, 행선지처럼 열차마다 달라지는 값은 포함해야 의미 있는 추천이 나온다.
  final bool includeInBestPattern;

  /// 이 필드의 선택지가 다른 필드 값에 따라 달라질 때, 그 다른 필드의 key.
  /// 예: "행선지" 선택지는 "호선" 값에 따라 달라진다.
  final String? optionsDependOnFieldKey;

  /// [optionsDependOnFieldKey] 필드의 현재 값 → 이 필드에서 보여줄 선택지.
  /// [optionsDependOnFieldKey]가 설정돼 있으면 [options] 대신 이 맵을 사용한다.
  final Map<String, List<FieldOption>>? optionsByDependencyValue;
}

/// 하나의 반복 행동(예: 지하철 통근)을 앱에 등록하기 위한 플러그인 정의.
///
/// 지하철 외 다른 반복 행동을 추가하려면 이 클래스를 구현하고
/// [lib/activity_types/activity_type_registry.dart]의 목록에 추가하기만 하면 된다 —
/// 기록 폼, 통계 필터, 통계 계산 엔진은 모두 이 정의를 그대로 재사용한다.
abstract class ActivityType {
  const ActivityType();

  String get id;
  String get displayName;
  IconData get icon;

  /// 기록 시 입력받는 필드 목록. 요일/시간대는 timestamp에서 파생되므로 여기 포함하지 않는다.
  List<ActivityFieldSchema> get fieldSchema;

  /// [fieldSchema] 중 결과값으로 쓰이는 필드의 key.
  String get outcomeFieldKey;

  /// 새 기록을 입력할 때 폼에 채워둘 기본값.
  Map<String, dynamic> get defaultFieldValues;
}
