import 'package:collection/collection.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../core/utils/day_of_week.dart';
import '../../../folders/domain/folder.dart';
import '../../application/stats_engine.dart';
import '../../domain/best_pattern.dart';

/// [BestPattern]을 "베스트" 카드와 "어디서 앉을까" 순위가 똑같은 형식으로 보여주기 위한
/// 줄 단위 포매팅. 두 화면이 같은 로직을 복붙하지 않도록 여기 한 곳에 모아둔다.
class BestPatternFormat {
  const BestPatternFormat._();

  /// "18:00 선릉역 출발"처럼 시간 뒤에 탑승역을 붙인다. 탑승역은 조합 조건이 아니라
  /// 참고 정보로만 들어오므로 없을 수도 있다.
  static String timeLine(BestPattern pattern) {
    final startMinute = pattern.conditions[timeBucketDimensionKey] as int?;
    if (startMinute == null) return '-';
    final hour = (startMinute ~/ 60) % 24;
    final minute = startMinute % 60;
    final time =
        '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

    final boardingStation = pattern.conditions['boardingStation'] as String?;
    if (boardingStation == null || boardingStation.isEmpty) return time;
    return '$time $boardingStation 출발';
  }

  /// [field]가 [ActivityFieldSchema.optionsDependOnFieldKey]로 다른 필드에 의존하는
  /// singleSelect라면(예: 행선지가 호선에 의존) 그 의존값 기준 옵션 목록을 찾고,
  /// 아니면 고정 옵션 목록을 그대로 쓴다.
  static List<FieldOption> _optionsFor(
    ActivityFieldSchema field,
    Map<String, dynamic> conditions,
  ) {
    final dependsOn = field.optionsDependOnFieldKey;
    if (dependsOn == null) return field.options;
    return field.optionsByDependencyValue?[conditions[dependsOn]] ?? const [];
  }

  /// carNumber/doorNumber가 둘 다 있으면 "3-2"(서울 지하철 관용 표기)로 합쳐서 보여주고,
  /// 그 외 필드(호선, 행선지 등)는 스키마 라벨을 그대로 나열한다.
  static String subwayInfoLine(
    BestPattern pattern,
    ActivityType activityType,
    Folder folder,
  ) {
    final hasCarDoor =
        pattern.conditions.containsKey('carNumber') &&
        pattern.conditions.containsKey('doorNumber');

    final parts = <String>[];
    for (final field
        in activityType.fieldSchema(folder).where((f) => !f.isOutcomeField)) {
      if (field.key == 'boardingStation') continue; // 시간 줄에 "OO역 출발"로 이미 표시
      if (!pattern.conditions.containsKey(field.key)) continue;
      if (hasCarDoor && field.key == 'doorNumber') {
        continue; // carNumber에서 같이 처리
      }
      final value = pattern.conditions[field.key];
      if (hasCarDoor && field.key == 'carNumber') {
        parts.add('$value-${pattern.conditions['doorNumber']}');
      } else if (field.type == FieldType.singleSelect) {
        final option = _optionsFor(
          field,
          pattern.conditions,
        ).firstWhereOrNull((o) => o.value == value);
        parts.add(option?.label ?? '$value');
      } else {
        parts.add('$value');
      }
    }

    return parts.join(' ');
  }

  /// "도곡역에서 착석"처럼 조합 안에서 가장 자주 앉은 역 하나만 보여준다(비율 표시 없음).
  static String stationLine(BestPattern pattern) {
    if (pattern.stationBreakdown.isEmpty) return '-';
    return '${pattern.stationBreakdown.first.value}에서 착석';
  }

  /// "화요일 11:30에 대기시간 없이 입장했습니다"처럼, 요일까지 포함해 한 문장으로
  /// 요약한다. [ActivityType.rankAcrossAllWeekdays]인 활동 유형(웨이팅)에서 쓴다 —
  /// 그런 유형은 [dayOfWeekDimensionKey]가 조합 조건에 포함돼 있어 오늘 요일이
  /// 아니라 실제로 가장 좋았던 요일이 [pattern.conditions]에 담겨 있다.
  static String weekdayTimingLine(BestPattern pattern) {
    final weekday = pattern.conditions[dayOfWeekDimensionKey] as int?;
    final startMinute = pattern.conditions[timeBucketDimensionKey] as int?;
    if (weekday == null || startMinute == null) return '-';
    final time =
        '${(startMinute ~/ 60).toString().padLeft(2, '0')}:'
        '${(startMinute % 60).toString().padLeft(2, '0')}';
    return '${weekdayLabel(weekday)}요일 $time에 ${_waitClause(pattern)}입장했습니다';
  }

  /// [pattern.stationBreakdown]에 담긴 대기시간(분) 중 최댓값을 찾아 "대기시간
  /// 없이 " 또는 "대기시간 N분 이내로 " 형태의 접두 구절을 만든다.
  static String _waitClause(BestPattern pattern) {
    if (pattern.stationBreakdown.isEmpty) return '';
    final maxWait = pattern.stationBreakdown
        .map((s) => int.tryParse(s.value) ?? 0)
        .reduce((a, b) => a > b ? a : b);
    return maxWait <= 0 ? '대기시간 없이 ' : '대기시간 $maxWait분 이내로 ';
  }
}
