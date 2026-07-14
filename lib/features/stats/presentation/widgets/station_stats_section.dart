import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../application/stats_providers.dart';

/// 탑승역별 착석 확률 + 주로 앉은 역 빈도를 보여준다.
/// 둘 다 [fieldBreakdownProvider]로 계산하지만, "앉은 역"은 착석했을 때만 기록되는
/// 필드라 모든 그룹의 확률이 항상 100%로 나온다 — 그래서 확률 대신 빈도(횟수)로 보여준다.
class StationStatsSection extends ConsumerWidget {
  const StationStatsSection({super.key, required this.folderId});

  final String folderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const topCount = 3;
    final boardingRanking = ref
        .watch(fieldBreakdownProvider(folderId, 'boardingStation'))
        .take(topCount)
        .toList();
    final seatedRanking = ref
        .watch(fieldBreakdownProvider(folderId, 'seatedStation'))
        .take(topCount)
        .toList();

    if (boardingRanking.isEmpty && seatedRanking.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (boardingRanking.isNotEmpty) ...[
          Text('탑승역별 착석 확률', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final entry in boardingRanking)
            _StationRow(
              key: ValueKey('boarding-${entry.conditions['boardingStation']}'),
              station: '${entry.conditions['boardingStation']}',
              trailing:
                  '${(entry.probability * 100).round()}% · ${entry.sampleSize}건',
            ),
          const SizedBox(height: 24),
        ],
        if (seatedRanking.isNotEmpty) ...[
          Text('주로 앉은 역', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final entry in seatedRanking)
            _StationRow(
              key: ValueKey('seated-${entry.conditions['seatedStation']}'),
              station: '${entry.conditions['seatedStation']}',
              trailing: '${entry.sampleSize}회',
            ),
        ],
      ],
    );
  }
}

class _StationRow extends StatelessWidget {
  const _StationRow({super.key, required this.station, required this.trailing});

  final String station;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final (background, accent) = AppColors.colorForCategory(station);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Card(
        color: background,
        margin: EdgeInsets.zero,
        child: ListTile(
          dense: true,
          leading: Icon(CupertinoIcons.location_solid, color: accent),
          title: Text(station),
          trailing: Text(
            trailing,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: accent),
          ),
        ),
      ),
    );
  }
}
