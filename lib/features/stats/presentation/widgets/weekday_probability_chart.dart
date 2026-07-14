import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../activity_types/activity_type_registry.dart';
import '../../../../core/utils/day_of_week.dart';
import '../../../activity_log/application/activity_record_providers.dart';
import '../../../folders/application/folder_providers.dart';
import '../../application/stats_engine.dart';
import '../../application/stats_providers.dart';

/// 현재 선택된 시간대 조건(요일 제외)을 고정한 채, 요일별 착석 확률 변화를 보여준다.
/// 시간대만으로는 요일별로 열차 혼잡도가 크게 달라 정보가 적어서, 시간대 대신 요일을
/// 가로축으로 삼는다. 주말에도 통근 기록이 있을 수 있으니 데이터가 없는 요일도
/// (0%짜리 막대로) 항상 월~일 7개를 다 보여준다.
class WeekdayProbabilityChart extends ConsumerWidget {
  const WeekdayProbabilityChart({super.key, required this.folderId});

  final String folderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records =
        ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];
    if (records.isEmpty) return const SizedBox.shrink();

    final filter = ref.watch(statsFilterControllerProvider(folderId));
    final folder = ref.watch(folderByIdProvider(folderId));
    final outcomeKey = ref
        .watch(activityTypeByIdProvider(folder.activityTypeId))
        .outcomeFieldKey;
    final baseFilter = filter.copyWith(dayOfWeek: null);

    final bars = <BarChartGroupData>[];
    for (var weekday = DateTime.monday; weekday <= DateTime.sunday; weekday++) {
      final result = StatsEngine.computeResult(
        records: records,
        filter: baseFilter.copyWith(dayOfWeek: weekday),
        outcomeKey: outcomeKey,
      );
      bars.add(
        BarChartGroupData(
          x: weekday,
          barRods: [
            BarChartRodData(
              toY: (result.probability ?? 0) * 100,
              width: 20,
              borderRadius: BorderRadius.circular(6),
              color: result.matchedCount == 0
                  ? Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.15)
                  : Theme.of(context).colorScheme.primary,
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.only(top: 14),
        child: BarChart(
          BarChartData(
            maxY: 100,
            minY: 0,
            barGroups: bars,
            titlesData: FlTitlesData(
              leftTitles: const AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 32,
                  interval: 50,
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) => Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      weekdayLabel(value.toInt()),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
            ),
            gridData: const FlGridData(drawVerticalLine: false),
            borderData: FlBorderData(show: false),
          ),
        ),
      ),
    );
  }
}
