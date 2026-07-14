import 'package:flutter/material.dart';

import '../../features/folders/domain/folder.dart';
import '../activity_type.dart';

/// 세 번째 [ActivityType] 구현체 — 지하철/카페 웨이팅처럼 코드로 미리 정의된
/// 스키마가 아니라, **폴더를 만들 때 사용자가 직접** 조건(이름/타입/단위)과 결과
/// 이름을 정의하는 범용 활동 유형이다("나만의 공식"). 그래서 [fieldSchema]/
/// [defaultFieldValues]는 고정 상수가 아니라 [folder.customFieldSchema]를 읽는다.
///
/// 결과값 필드의 key는 폴더마다 다를 필요가 없어서(라벨만 다르면 됨) `success`로
/// 고정한다 — 그래야 [outcomeFieldKey]가 folder 없이도 정의될 수 있다.
class ResearchActivityType extends ActivityType {
  const ResearchActivityType();

  static const outcomeKey = 'success';

  @override
  String get id => 'research';

  @override
  String get displayName => '나만의 공식';

  @override
  IconData get icon => Icons.science_outlined;

  @override
  String get outcomeFieldKey => outcomeKey;

  @override
  bool get weekdayMatters => false;

  @override
  List<ActivityFieldSchema> fieldSchema(Folder folder) => [
    ...folder.customFieldSchema ?? const [],
    ActivityFieldSchema(
      key: outcomeKey,
      label: folder.resultLabel?.isNotEmpty == true
          ? folder.resultLabel!
          : '성공 여부',
      type: FieldType.boolean,
      isOutcomeField: true,
    ),
  ];

  @override
  Map<String, dynamic> defaultFieldValues(Folder folder) => {
    for (final field in fieldSchema(folder)) field.key: _defaultFor(field),
  };

  static dynamic _defaultFor(ActivityFieldSchema field) {
    switch (field.type) {
      case FieldType.boolean:
        return false;
      case FieldType.integer:
        return field.min?.toInt() ?? 0;
      case FieldType.decimal:
        return field.min?.toDouble() ?? 0.0;
      case FieldType.singleSelect:
        return field.options.isEmpty ? '' : field.options.first.value;
      case FieldType.text:
        return '';
    }
  }
}
