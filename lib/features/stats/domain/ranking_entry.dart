import 'package:freezed_annotation/freezed_annotation.dart';

part 'ranking_entry.freezed.dart';

/// 랭킹 화면 한 줄 — 특정 조건 조합의 표본 수와 착석 확률.
@freezed
abstract class RankingEntry with _$RankingEntry {
  const factory RankingEntry({
    required Map<String, dynamic> conditions,
    required int sampleSize,
    required double probability,
  }) = _RankingEntry;
}
