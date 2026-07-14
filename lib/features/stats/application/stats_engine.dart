import 'package:collection/collection.dart';

import '../../../core/utils/day_of_week.dart';
import '../../activity_log/domain/activity_record.dart';
import '../domain/best_pattern.dart';
import '../domain/ranking_entry.dart';
import '../domain/stats_filter.dart';
import '../domain/stats_result.dart';

/// 조건별 착석(결과값) 확률을 계산하는 순수 함수 모음.
///
/// 어떤 [ActivityType]의 기록이든 동작한다 — outcomeKey만 넘겨주면 지하철이 아닌
/// 다른 활동 유형의 통계도 동일한 로직으로 계산된다.
/// [ActivityRecord.fields]에는 없지만 timestamp에서 파생되는 차원을 랭킹에 포함시키고
/// 싶을 때 [StatsEngine.computeRanking]의 dimensionKeys에 이 키를 넣어주면 된다.
const timeBucketDimensionKey = 'timeBucket';

/// [dayOfWeekOf]로 파생되는 요일 차원의 키. "웨이팅"처럼 오늘 요일이 아니라
/// 전체 요일 중 가장 좋은 요일을 찾고 싶은 활동 유형의 조합 랭킹에 쓴다.
const dayOfWeekDimensionKey = 'dayOfWeek';

class StatsEngine {
  const StatsEngine._();

  static dynamic _dimensionValue(ActivityRecord record, String key) {
    if (key == timeBucketDimensionKey) return timeBucketOf(record.timestamp);
    if (key == dayOfWeekDimensionKey) return dayOfWeekOf(record.timestamp);
    return record.fields[key];
  }

  /// [infoKeys]에 대해 그룹 안에서 값이 비어있지 않은 첫 기록의 값을 뽑는다.
  /// 그룹핑에는 관여하지 않고(표본을 쪼개지 않고) 결과 표시용 참고 정보로만 붙는다 —
  /// 예: 탑승역은 한 폴더 안에서 거의 고정값이라 그룹 조건에 넣진 않지만, 결과 카드에는
  /// 보여주고 싶을 때 쓴다.
  static Map<String, dynamic> _representativeInfo(
    List<ActivityRecord> group,
    List<String> infoKeys,
  ) {
    final info = <String, dynamic>{};
    for (final key in infoKeys) {
      for (final record in group) {
        final value = _dimensionValue(record, key);
        if (value != null && '$value'.trim().isNotEmpty) {
          info[key] = value;
          break;
        }
      }
    }
    return info;
  }

  static bool matchesFilter(ActivityRecord record, StatsFilter filter) {
    for (final entry in filter.fieldConditions.entries) {
      if (record.fields[entry.key] != entry.value) return false;
    }
    if (filter.dayOfWeek != null &&
        dayOfWeekOf(record.timestamp) != filter.dayOfWeek) {
      return false;
    }
    if (filter.timeBucket != null &&
        timeBucketOf(record.timestamp) != filter.timeBucket) {
      return false;
    }
    return true;
  }

  static StatsResult computeResult({
    required List<ActivityRecord> records,
    required StatsFilter filter,
    required String outcomeKey,
  }) {
    final matched = records
        .where((r) => matchesFilter(r, filter))
        .toList(growable: false);
    final seated = matched.where((r) => r.fields[outcomeKey] == true).length;
    return StatsResult(
      matchedCount: matched.length,
      seatedCount: seated,
      probability: matched.isEmpty ? null : seated / matched.length,
    );
  }

  /// [dimensionKeys] 조합(예: line/carNumber/doorNumber)으로 기록을 그룹핑해
  /// 표본 수가 [minSampleSize] 이상인 그룹만 확률 내림차순으로 반환한다.
  /// 동률이면 표본 수가 많은 쪽을 우선한다(더 신뢰할 수 있는 데이터).
  static List<RankingEntry> computeRanking({
    required List<ActivityRecord> records,
    required List<String> dimensionKeys,
    required String outcomeKey,
    int minSampleSize = 3,
    List<String> infoKeys = const [],
  }) {
    final groups = groupBy<ActivityRecord, String>(
      records,
      (r) => dimensionKeys.map((k) => _dimensionValue(r, k)).join('|'),
    );

    final entries = <RankingEntry>[];
    for (final group in groups.values) {
      if (group.length < minSampleSize) continue;
      final seated = group.where((r) => r.fields[outcomeKey] == true).length;
      final conditions = {
        for (final key in dimensionKeys) key: _dimensionValue(group.first, key),
        ..._representativeInfo(group, infoKeys),
      };
      entries.add(
        RankingEntry(
          conditions: conditions,
          sampleSize: group.length,
          probability: seated / group.length,
        ),
      );
    }

    entries.sort((a, b) {
      final byProbability = b.probability.compareTo(a.probability);
      if (byProbability != 0) return byProbability;
      final bySampleSize = b.sampleSize.compareTo(a.sampleSize);
      if (bySampleSize != 0) return bySampleSize;
      return a.conditions.toString().compareTo(b.conditions.toString());
    });

    return entries;
  }

  /// "베스트"/"어디서 앉을까" 순위용 계산. [records](보통 폴더 전체 기록, 필요하면 요일로
  /// 미리 필터링된 것)에서 착석한 기록만 모아 [dimensionKeys] 조합으로 그룹핑하고,
  /// 큰 그룹 순으로 최대 [limit]개를 뽑는다. 각 조합 안에서 [outcomeDetailKey](예: 앉은
  /// 역)이 어떻게 나뉘는지도 함께 계산한다. [minSampleSize] 미만인 조합은 제외한다.
  static List<BestPattern> computeTopPatterns({
    required List<ActivityRecord> records,
    required List<String> dimensionKeys,
    required String outcomeKey,
    required String? outcomeDetailKey,
    int minSampleSize = 2,
    List<String> infoKeys = const [],
    int limit = 3,
  }) {
    if (records.isEmpty) return const [];
    final seatedRecords = records
        .where((r) => r.fields[outcomeKey] == true)
        .toList(growable: false);
    if (seatedRecords.isEmpty) return const [];

    final groups = groupBy<ActivityRecord, String>(
      seatedRecords,
      (r) => dimensionKeys.map((k) => _dimensionValue(r, k)).join('|'),
    );

    final qualifying =
        groups.values.where((g) => g.length >= minSampleSize).toList()
          ..sort((a, b) => b.length.compareTo(a.length));

    return qualifying.take(limit).map((group) {
      final conditions = {
        for (final key in dimensionKeys) key: _dimensionValue(group.first, key),
        ..._representativeInfo(group, infoKeys),
      };

      final stationBreakdown = <StationShare>[];
      if (outcomeDetailKey != null) {
        final detailGroups = groupBy<ActivityRecord, String>(
          group.where(
            (r) => '${r.fields[outcomeDetailKey] ?? ''}'.trim().isNotEmpty,
          ),
          (r) => '${r.fields[outcomeDetailKey]}',
        );
        stationBreakdown.addAll(
          detailGroups.entries.map(
            (e) => StationShare(
              value: e.key,
              count: e.value.length,
              share: e.value.length / group.length,
            ),
          ),
        );
        stationBreakdown.sort((a, b) => b.count.compareTo(a.count));
      }

      return BestPattern(
        conditions: conditions,
        comboSampleSize: group.length,
        totalSampleSize: records.length,
        headlineProbability: group.length / records.length,
        stationBreakdown: stationBreakdown,
      );
    }).toList();
  }

  /// [computeTopPatterns]의 1위만 필요할 때 쓰는 편의 함수.
  static BestPattern? computeBestPattern({
    required List<ActivityRecord> records,
    required List<String> dimensionKeys,
    required String outcomeKey,
    required String? outcomeDetailKey,
    int minSampleSize = 2,
    List<String> infoKeys = const [],
  }) {
    final top = computeTopPatterns(
      records: records,
      dimensionKeys: dimensionKeys,
      outcomeKey: outcomeKey,
      outcomeDetailKey: outcomeDetailKey,
      minSampleSize: minSampleSize,
      infoKeys: infoKeys,
      limit: 1,
    );
    return top.firstOrNull;
  }
}
