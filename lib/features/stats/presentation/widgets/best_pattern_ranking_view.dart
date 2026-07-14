import 'package:flutter/material.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../folders/domain/folder.dart';
import '../../domain/best_pattern.dart';
import 'best_pattern_format.dart';

/// "어디서 앉을까" — 착석 조합 1~3위를 "베스트" 카드와 같은 줄 형식(시간/노선정보/앉은 역 +
/// 우측 큰 퍼센트)으로 보여준다.
class BestPatternRankingView extends StatelessWidget {
  const BestPatternRankingView({
    super.key,
    required this.entries,
    required this.activityType,
    required this.folder,
  });

  final List<BestPattern> entries;
  final ActivityType activityType;
  final Folder folder;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          '같은 시간대·열차 조합으로 앉은 기록이 쌓이면 여기에 순위가 떠요.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < entries.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _PatternRow(
              rank: i + 1,
              pattern: entries[i],
              activityType: activityType,
              folder: folder,
            ),
          ),
      ],
    );
  }
}

class _PatternRow extends StatelessWidget {
  const _PatternRow({
    required this.rank,
    required this.pattern,
    required this.activityType,
    required this.folder,
  });

  final int rank;
  final BestPattern pattern;
  final ActivityType activityType;
  final Folder folder;

  @override
  Widget build(BuildContext context) {
    final (background, accent) = AppColors
        .categoryPalette[(rank - 1) % AppColors.categoryPalette.length];
    final percentLabel = '${(pattern.headlineProbability * 100).round()}%';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.outline, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$rank위',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: accent,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (activityType.rankAcrossAllWeekdays)
                    _Line(BestPatternFormat.weekdayTimingLine(pattern))
                  else ...[
                    _Line(BestPatternFormat.timeLine(pattern)),
                    _Line(
                      BestPatternFormat.subwayInfoLine(
                        pattern,
                        activityType,
                        folder,
                      ),
                    ),
                    if (pattern.stationBreakdown.isNotEmpty)
                      _Line(BestPatternFormat.stationLine(pattern)),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              percentLabel,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: accent,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.value);

  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Text(
        value,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
