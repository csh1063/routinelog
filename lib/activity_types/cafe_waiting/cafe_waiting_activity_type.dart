import 'package:flutter/material.dart';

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
  String get displayName => '카페/맛집 웨이팅';

  @override
  IconData get icon => Icons.local_cafe;

  @override
  List<ActivityFieldSchema> get fieldSchema => const [
    ActivityFieldSchema(
      key: 'weather',
      label: '날씨',
      type: FieldType.singleSelect,
      options: cafeWeatherOptions,
      allowCustomValue: true,
    ),
    ActivityFieldSchema(
      key: 'entered',
      label: '입장 여부',
      type: FieldType.boolean,
      isOutcomeField: true,
    ),
    ActivityFieldSchema(
      key: 'waitMinutes',
      label: '대기한 시간(분)',
      type: FieldType.integer,
      min: 0,
      max: 60,
      // 연속값이라 조합 그룹핑(베스트/랭킹)에 넣으면 표본이 값마다 다 갈라진다 —
      // 기록에는 남기되 확률 계산 조합에는 넣지 않는다.
      includeInRanking: false,
      includeInBestPattern: false,
    ),
  ];

  @override
  String get outcomeFieldKey => 'entered';

  @override
  Map<String, dynamic> get defaultFieldValues => const {
    'weather': 'sunny',
    'entered': false,
    'waitMinutes': 0,
  };
}
