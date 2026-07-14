import 'package:flutter/widgets.dart';

import '../features/folders/domain/folder.dart';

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

  Map<String, dynamic> toJson() => {'value': value, 'label': label};

  factory FieldOption.fromJson(Map<String, dynamic> json) =>
      FieldOption(json['value'] as String, json['label'] as String);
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
    this.preferTextInput = false,
    this.copyValueFromFieldKey,
    this.stepSize,
    this.largeStepThreshold,
    this.largeStepSize,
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

  /// [FieldType.integer]/[FieldType.decimal]에서 +/- 스테퍼 대신 숫자를 직접
  /// 타이핑하는 입력칸으로 그릴지 여부. 대기 시간처럼 범위가 넓어 스테퍼로 누르기
  /// 번거로운 필드에 쓴다.
  final bool preferTextInput;

  /// [visibleOnlyWhenOutcomeTrue]인 필드가 결과값이 true로 바뀌어 처음 드러나는
  /// 순간, 이 key가 가리키는 다른 필드의 현재 값을 시작값으로 채워 넣는다.
  /// 예: "예상 대기시간"을 미리 적어뒀으면 "실제 대기시간"이 그 값으로 시작한다.
  final String? copyValueFromFieldKey;

  /// [FieldType.integer]/[FieldType.decimal] 스테퍼가 한 번 누를 때 늘고 주는 값.
  /// 지정하지 않으면 정수는 1, 실수는 0.1을 쓴다.
  final num? stepSize;

  /// 현재 값이 이 값 이상(증가 시)/초과(감소 시)면 [stepSize] 대신 [largeStepSize]로
  /// 늘고 준다 — 예: 60분까지는 10분 단위, 60분부터는 30분 단위로. 둘 다 지정했을
  /// 때만 동작한다.
  final num? largeStepThreshold;
  final num? largeStepSize;

  /// "연구" 활동 유형처럼 사용자가 직접 정의한 스키마를 DB에 저장할 때 쓴다.
  /// [optionsDependOnFieldKey]/[optionsByDependencyValue]/[visibleOnlyWhenOutcomeTrue]는
  /// 사용자 정의 스키마에서는 쓰이지 않아 직렬화하지 않는다.
  Map<String, dynamic> toJson() => {
    'key': key,
    'label': label,
    'type': type.name,
    'options': options.map((o) => o.toJson()).toList(),
    'allowCustomValue': allowCustomValue,
    'min': min,
    'max': max,
    'isOutcomeField': isOutcomeField,
    'includeInRanking': includeInRanking,
    'includeInBestPattern': includeInBestPattern,
    'preferTextInput': preferTextInput,
  };

  factory ActivityFieldSchema.fromJson(Map<String, dynamic> json) =>
      ActivityFieldSchema(
        key: json['key'] as String,
        label: json['label'] as String,
        type: FieldType.values.byName(json['type'] as String),
        options: (json['options'] as List<dynamic>? ?? const [])
            .map((o) => FieldOption.fromJson(o as Map<String, dynamic>))
            .toList(),
        allowCustomValue: json['allowCustomValue'] as bool? ?? false,
        min: json['min'] as num?,
        max: json['max'] as num?,
        isOutcomeField: json['isOutcomeField'] as bool? ?? false,
        includeInRanking: json['includeInRanking'] as bool? ?? true,
        includeInBestPattern: json['includeInBestPattern'] as bool? ?? true,
        preferTextInput: json['preferTextInput'] as bool? ?? false,
      );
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
  /// 대부분의 활동 유형은 [folder]와 무관하게 고정된 스키마를 반환하지만, "연구"처럼
  /// 폴더마다 사용자가 직접 정의한 스키마를 쓰는 경우엔 [folder]에서 읽어온다.
  List<ActivityFieldSchema> fieldSchema(Folder folder);

  /// [fieldSchema]에서 결과값으로 쓰이는 필드의 key.
  String get outcomeFieldKey;

  /// 새 기록을 입력할 때 폼에 채워둘 기본값.
  Map<String, dynamic> defaultFieldValues(Folder folder);

  /// true면 "베스트" 계산에서 요일도 조합 조건에 포함시켜, 오늘 요일과 상관없이
  /// 전체 요일 중 확률이 가장 높은 요일+시간대 조합을 찾는다. "웨이팅"처럼
  /// "오늘"이 아니라 "언제가 제일 좋은지"가 궁금한 활동 유형에서 켠다 — 지하철처럼
  /// "오늘 요일" 기준 추천이 자연스러운 경우가 기본값(false)이다.
  bool get rankAcrossAllWeekdays => false;

  /// false면 상세 화면에서 요일 관련 UI(요일 필터, "요일별 확률" 차트)를 전부
  /// 숨기고, "베스트" 계산도 오늘 요일로 좁히지 않는다. "나만의 공식"처럼 요일이
  /// 조건으로서 의미가 없는 활동 유형에서 끈다 — 지하철/웨이팅처럼 요일이 실제
  /// 조건이 되는 경우가 기본값(true)이다.
  bool get weekdayMatters => true;
}
