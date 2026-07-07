import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_filter.freezed.dart';

/// 통계 화면에서 사용자가 고른 필터 조건.
///
/// [fieldConditions]는 활동 유형별 필드(예: line, carNumber, doorNumber)에 대한
/// "이 값과 같아야 한다" 조건이고, [dayOfWeek]/[timeBucket]은 timestamp에서 파생되는
/// 모든 활동 유형 공통 차원이라 별도 필드로 둔다.
@freezed
abstract class StatsFilter with _$StatsFilter {
  const factory StatsFilter({
    @Default({}) Map<String, dynamic> fieldConditions,
    int? dayOfWeek,
    int? timeBucket,
  }) = _StatsFilter;
}
