import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/day_of_week.dart';
import '../../../folders/domain/folder.dart';
import '../../application/stats_providers.dart';
import 'best_pattern_format.dart';

/// 폴더 화면 맨 위에서 "언제 · 어느 열차 · 몇 %로 어디에 앉게 되는지"를 한 카드로 보여준다.
/// [dayOfWeek]가 null이면 폴더 전체 기록("전체 베스트"), 값이 있으면 그 요일 기록만으로
/// 계산한다("X요일 베스트") — 폴더 상세 화면의 요일 필터를 그대로 따라간다.
class TopRecommendationCard extends ConsumerWidget {
  const TopRecommendationCard({
    super.key,
    required this.folderId,
    required this.activityType,
    required this.folder,
    this.dayOfWeek,
  });

  final String folderId;
  final ActivityType activityType;
  final Folder folder;
  final int? dayOfWeek;

  String get _title =>
      dayOfWeek == null ? '전체 베스트' : '${weekdayLabel(dayOfWeek!)}요일 베스트';

  String get _emptyStateTitle => dayOfWeek == null
      ? '아직 추천할 만큼 데이터가 없어요'
      : '${weekdayLabel(dayOfWeek!)}요일엔 추천할 만큼 데이터가 없어요';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pattern = ref.watch(
      bestPatternResultProvider(folderId, dayOfWeek: dayOfWeek),
    );

    if (pattern == null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.lavender,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.outline, width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _emptyStateTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              const Text('같은 조건 조합의 기록이 2건 이상 쌓이면 여기에 추천이 떠요.'),
            ],
          ),
        ),
      );
    }

    final percentLabel = '${(pattern.headlineProbability * 100).round()}%';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.outline, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.mintAccent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (activityType.rankAcrossAllWeekdays)
                    _ResultLine(
                      value: BestPatternFormat.weekdayTimingLine(pattern),
                    )
                  else ...[
                    _ResultLine(value: BestPatternFormat.timeLine(pattern)),
                    _ResultLine(
                      value: BestPatternFormat.subwayInfoLine(
                        pattern,
                        activityType,
                        folder,
                      ),
                    ),
                    if (pattern.stationBreakdown.isNotEmpty)
                      _ResultLine(
                        value: BestPatternFormat.stationLine(pattern),
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              percentLabel,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: AppColors.mintAccent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultLine extends StatelessWidget {
  const _ResultLine({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        value,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}
