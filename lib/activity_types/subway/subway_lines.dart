import '../activity_type.dart';

/// 서울 지하철 주요 호선 기본 목록.
///
/// [ActivityFieldSchema.allowCustomValue]가 true이므로 이 목록에 없는 노선도
/// 사용자가 직접 입력해 기록할 수 있다 — 하드코딩된 값으로 잠겨있지 않다.
const seoulMetroLineOptions = <FieldOption>[
  FieldOption('1호선', '1호선'),
  FieldOption('2호선', '2호선'),
  FieldOption('3호선', '3호선'),
  FieldOption('4호선', '4호선'),
  FieldOption('5호선', '5호선'),
  FieldOption('6호선', '6호선'),
  FieldOption('7호선', '7호선'),
  FieldOption('8호선', '8호선'),
  FieldOption('9호선', '9호선'),
  FieldOption('경의중앙선', '경의중앙선'),
  FieldOption('공항철도', '공항철도'),
  FieldOption('신분당선', '신분당선'),
  FieldOption('수인분당선', '수인분당선'),
  FieldOption('경춘선', '경춘선'),
];
