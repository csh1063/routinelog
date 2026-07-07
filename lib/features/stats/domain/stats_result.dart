import 'package:freezed_annotation/freezed_annotation.dart';

part 'stats_result.freezed.dart';

/// 특정 필터 조건에 대한 확률 계산 결과.
///
/// [probability]가 null이면 매칭되는 기록이 하나도 없다는 뜻이다(0%가 아님).
@freezed
abstract class StatsResult with _$StatsResult {
  const factory StatsResult({
    required int matchedCount,
    required int seatedCount,
    double? probability,
  }) = _StatsResult;
}
