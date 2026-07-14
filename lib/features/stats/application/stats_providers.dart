import 'package:collection/collection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../activity_types/activity_type.dart';
import '../../../activity_types/activity_type_registry.dart';
import '../../../core/utils/day_of_week.dart';
import '../../activity_log/application/activity_record_providers.dart';
import '../../folders/application/folder_providers.dart';
import '../../folders/domain/folder.dart';
import '../domain/best_pattern.dart';
import '../domain/ranking_entry.dart';
import '../domain/stats_filter.dart';
import '../domain/stats_result.dart';
import 'stats_engine.dart';

part 'stats_providers.g.dart';

@riverpod
class StatsFilterController extends _$StatsFilterController {
  @override
  StatsFilter build(String folderId) => const StatsFilter();

  void setFieldCondition(String key, dynamic value) {
    state = state.copyWith(
      fieldConditions: {...state.fieldConditions, key: value},
    );
  }

  void clearFieldCondition(String key) {
    final next = {...state.fieldConditions}..remove(key);
    state = state.copyWith(fieldConditions: next);
  }

  void setDayOfWeek(int? weekday) {
    state = state.copyWith(dayOfWeek: weekday);
  }

  void setTimeBucket(int? minuteOfDay) {
    state = state.copyWith(timeBucket: minuteOfDay);
  }

  void clear() => state = const StatsFilter();
}

@riverpod
StatsResult statsResult(Ref ref, String folderId) {
  final records =
      ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];
  final filter = ref.watch(statsFilterControllerProvider(folderId));
  final folder = ref.watch(folderByIdProvider(folderId));
  final outcomeKey = ref
      .watch(activityTypeByIdProvider(folder.activityTypeId))
      .outcomeFieldKey;

  return StatsEngine.computeResult(
    records: records,
    filter: filter,
    outcomeKey: outcomeKey,
  );
}

/// [dimensionKeys]/[outcomeDetailKey]는 "베스트"·"어디서 앉을까"가 공유하는 조합
/// 정의라 여기 한 곳에서 만든다.
(List<String> dimensionKeys, String? outcomeDetailKey) _bestPatternDimensions(
  ActivityType type,
  Folder folder,
) {
  final schema = type.fieldSchema(folder);
  final dimensionKeys = [
    if (type.rankAcrossAllWeekdays) dayOfWeekDimensionKey,
    ...schema
        .where(
          (f) =>
              !f.isOutcomeField &&
              !f.visibleOnlyWhenOutcomeTrue &&
              f.includeInBestPattern,
        )
        .map((f) => f.key),
    timeBucketDimensionKey,
  ];
  final outcomeDetailKey = schema
      .firstWhereOrNull((f) => f.visibleOnlyWhenOutcomeTrue)
      ?.key;
  return (dimensionKeys, outcomeDetailKey);
}

/// "베스트" 카드용 계산. [dayOfWeek]를 넘기면 그 요일 기록만으로 좁혀서 계산한다
/// (폴더 리스트 카드는 오늘 요일로 좁혀서, 폴더 상세 화면은 필터의 요일 선택을 그대로 따른다 —
/// 선택 안 했으면 null이라 전체 기록으로 계산된다).
@riverpod
BestPattern? bestPatternResult(Ref ref, String folderId, {int? dayOfWeek}) {
  final allRecords =
      ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];
  final records = dayOfWeek == null
      ? allRecords
      : allRecords.where((r) => dayOfWeekOf(r.timestamp) == dayOfWeek).toList();
  final folder = ref.watch(folderByIdProvider(folderId));
  final type = ref.watch(activityTypeByIdProvider(folder.activityTypeId));
  final (dimensionKeys, outcomeDetailKey) = _bestPatternDimensions(
    type,
    folder,
  );

  return StatsEngine.computeBestPattern(
    records: records,
    dimensionKeys: dimensionKeys,
    outcomeKey: type.outcomeFieldKey,
    outcomeDetailKey: outcomeDetailKey,
    // 탑승역은 한 폴더 안에서 거의 고정값이라 조합 조건에는 넣지 않지만, "베스트" 카드에
    // "18:00 선릉역 출발"처럼 보여주고 싶어서 참고 정보로 붙인다.
    infoKeys: const ['boardingStation'],
  );
}

/// "어디서 앉을까" — [bestPatternResult]와 같은 조합 정의로 상위 [limit]개를 보여준다.
@riverpod
List<BestPattern> topBestPatterns(
  Ref ref,
  String folderId, {
  int? dayOfWeek,
  int limit = 3,
}) {
  final allRecords =
      ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];
  final records = dayOfWeek == null
      ? allRecords
      : allRecords.where((r) => dayOfWeekOf(r.timestamp) == dayOfWeek).toList();
  final folder = ref.watch(folderByIdProvider(folderId));
  final type = ref.watch(activityTypeByIdProvider(folder.activityTypeId));
  final (dimensionKeys, outcomeDetailKey) = _bestPatternDimensions(
    type,
    folder,
  );

  return StatsEngine.computeTopPatterns(
    records: records,
    dimensionKeys: dimensionKeys,
    outcomeKey: type.outcomeFieldKey,
    outcomeDetailKey: outcomeDetailKey,
    infoKeys: const ['boardingStation'],
    limit: limit,
  );
}

/// 탑승역/앉은 역처럼 [ActivityFieldSchema.includeInRanking]이 false라 기본 랭킹에서
/// 빠진 필드도, "이 필드 하나만"으로는 통계를 보고 싶을 때 쓰는 범용 프로바이더.
@riverpod
List<RankingEntry> fieldBreakdown(
  Ref ref,
  String folderId,
  String fieldKey, {
  int minSampleSize = 2,
}) {
  final records =
      ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];
  final folder = ref.watch(folderByIdProvider(folderId));
  final outcomeKey = ref
      .watch(activityTypeByIdProvider(folder.activityTypeId))
      .outcomeFieldKey;

  final nonEmpty = records
      .where((r) => '${r.fields[fieldKey] ?? ''}'.trim().isNotEmpty)
      .toList();

  return StatsEngine.computeRanking(
    records: nonEmpty,
    dimensionKeys: [fieldKey],
    outcomeKey: outcomeKey,
    minSampleSize: minSampleSize,
  );
}
