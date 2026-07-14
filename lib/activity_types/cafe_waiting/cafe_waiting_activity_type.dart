import 'package:flutter/material.dart';

import '../../features/folders/domain/folder.dart';
import '../activity_type.dart';
import 'cafe_weather_options.dart';

/// 맛집/카페 웨이팅 기록 활동 유형 — "이 날씨·요일·시간대엔 웨이팅 없이 들어갈 확률이
/// 몇 %일까"를 알아보기 위한 두 번째 [ActivityType] 구현체(지하철 다음).
///
/// 요일/방문 시각은 다른 활동 유형과 마찬가지로 기록의 timestamp에서 파생되므로
/// 별도 필드로 두지 않는다. "장소"도 필드가 아니라 폴더 하나하나가 카페/맛집
/// 하나를 가리키는 단위가 된다(지하철의 "퇴근" 폴더와 같은 패턴).
class CafeWaitingActivityType extends ActivityType {
  const CafeWaitingActivityType();

  @override
  String get id => 'cafeWaiting';

  @override
  String get displayName => '웨이팅';

  @override
  IconData get icon => Icons.local_cafe;

  @override
  List<ActivityFieldSchema> fieldSchema(Folder folder) => const [
    ActivityFieldSchema(
      key: 'weather',
      label: '날씨',
      type: FieldType.singleSelect,
      options: cafeWeatherOptions,
      allowCustomValue: true,
    ),
    ActivityFieldSchema(
      key: 'estimatedWaitMinutes',
      label: '예상 대기시간(분)',
      type: FieldType.integer,
      min: 0,
      includeInRanking: false,
      includeInBestPattern: false,
      // 60분까지는 10분 단위, 60분부터는 30분 단위로 -/+ 스테퍼로 고른다.
      stepSize: 10,
      largeStepThreshold: 60,
      largeStepSize: 30,
    ),
    ActivityFieldSchema(
      key: 'entered',
      label: '입장 여부',
      type: FieldType.boolean,
      isOutcomeField: true,
    ),
    ActivityFieldSchema(
      key: 'waitMinutes',
      label: '실제 대기시간(분)',
      type: FieldType.integer,
      min: 0,
      // 연속값이라 조합 그룹핑(베스트/랭킹)에 넣으면 표본이 값마다 다 갈라진다 —
      // 기록에는 남기되 확률 계산 조합에는 넣지 않는다.
      includeInRanking: false,
      includeInBestPattern: false,
      // 입장했을 때만 "몇 분 기다렸는지"가 의미 있다 — 입장 못 했으면 안 물어본다.
      visibleOnlyWhenOutcomeTrue: true,
      // 60분까지는 10분 단위, 60분부터는 30분 단위로 -/+ 스테퍼로 고른다.
      stepSize: 10,
      largeStepThreshold: 60,
      largeStepSize: 30,
      // 예상 대기시간을 적어뒀으면 실제 대기시간이 그 값으로 시작한다.
      copyValueFromFieldKey: 'estimatedWaitMinutes',
    ),
  ];

  @override
  String get outcomeFieldKey => 'entered';

  @override
  bool get rankAcrossAllWeekdays => true;

  @override
  Map<String, dynamic> defaultFieldValues(Folder folder) => const {
    'weather': 'sunny',
    'estimatedWaitMinutes': 0,
    'entered': false,
    'waitMinutes': 0,
  };
}
