import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../activity_types/activity_type_registry.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/day_of_week.dart';
import '../../../stats/application/stats_engine.dart';
import '../../../stats/application/stats_providers.dart';
import '../../../stats/domain/best_pattern.dart';
import '../../domain/folder.dart';

class FolderCard extends ConsumerWidget {
  const FolderCard({super.key, required this.folder, required this.onTap});

  final Folder folder;
  final VoidCallback onTap;

  /// "화 18:00 수인분당선 3-1 30%"처럼 베스트 조합을 한 줄로 요약한다. 지하철처럼
  /// "오늘 요일" 기준이 자연스러운 유형만 오늘 요일을 붙이고, "웨이팅"처럼 전체 요일 중
  /// 가장 좋은 요일을 찾는 유형은 그 결과가 실제로 가리키는 요일을, "나만의 공식"처럼
  /// 요일이 무관한 유형은 요일을 아예 붙이지 않는다.
  String _summaryLine(ActivityType activityType, BestPattern? pattern) {
    final showsTodayWeekday =
        activityType.weekdayMatters && !activityType.rankAcrossAllWeekdays;
    final today = DateTime.now().weekday;
    if (pattern == null) {
      return showsTodayWeekday
          ? '아직 ${weekdayLabel(today)}요일 기록이 없어요'
          : '아직 기록이 없어요';
    }

    final startMinute = pattern.conditions[timeBucketDimensionKey] as int?;
    final timeLabel = startMinute == null
        ? ''
        : '${(startMinute ~/ 60).toString().padLeft(2, '0')}:'
              '${(startMinute % 60).toString().padLeft(2, '0')}';

    final hasCarDoor =
        pattern.conditions.containsKey('carNumber') &&
        pattern.conditions.containsKey('doorNumber');
    final bestWeekday = pattern.conditions[dayOfWeekDimensionKey] as int?;
    final parts = <String>[
      if (showsTodayWeekday) weekdayLabel(today),
      if (!showsTodayWeekday && bestWeekday != null) weekdayLabel(bestWeekday),
      if (timeLabel.isNotEmpty) timeLabel,
    ];
    for (final field
        in activityType.fieldSchema(folder).where((f) => !f.isOutcomeField)) {
      // 리스트 한 줄 요약에는 행선지/탑승역은 빼고 간단히 보여준다(탑승역은 "베스트" 카드에서만).
      if (field.key == 'direction' || field.key == 'boardingStation') continue;
      if (!pattern.conditions.containsKey(field.key)) continue;
      if (hasCarDoor && field.key == 'doorNumber') continue;
      final value = pattern.conditions[field.key];
      if (hasCarDoor && field.key == 'carNumber') {
        parts.add('$value-${pattern.conditions['doorNumber']}');
      } else if (field.type == FieldType.singleSelect) {
        final option = field.options.firstWhereOrNull((o) => o.value == value);
        parts.add(option?.label ?? '$value');
      } else {
        parts.add('$value');
      }
    }
    parts.add('${(pattern.headlineProbability * 100).round()}%');
    return parts.join(' ');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activityType = ref.watch(
      activityTypeByIdProvider(folder.activityTypeId),
    );
    final pattern = ref.watch(
      bestPatternResultProvider(
        folder.id,
        dayOfWeek:
            activityType.weekdayMatters && !activityType.rankAcrossAllWeekdays
            ? DateTime.now().weekday
            : null,
      ),
    );
    final (background, accent) = AppColors.colorForCategory(
      folder.activityTypeId,
    );
    final summary = _summaryLine(activityType, pattern);

    return Card(
      color: background,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: accent,
                child: const Icon(
                  CupertinoIcons.folder_fill,
                  color: Colors.white,
                  size: 18,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          folder.name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            '· ${activityType.displayName}',
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: Colors.black.withValues(alpha: 0.45),
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      summary,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                CupertinoIcons.chevron_forward,
                color: Colors.black.withValues(alpha: 0.3),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
