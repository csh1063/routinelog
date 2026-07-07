import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../activity_types/activity_type_registry.dart';
import '../../../core/router/route_paths.dart';
import '../../activity_log/application/activity_record_providers.dart';
import '../../activity_log/presentation/widgets/record_list_tile.dart';
import '../../stats/application/stats_providers.dart';
import '../../stats/presentation/widgets/best_pattern_ranking_view.dart';
import '../../stats/presentation/widgets/filter_selector.dart';
import '../../stats/presentation/widgets/weekday_probability_chart.dart';
import '../../stats/presentation/widgets/probability_result_card.dart';
import '../../stats/presentation/widgets/station_stats_section.dart';
import '../../stats/presentation/widgets/top_recommendation_card.dart';
import '../application/folder_providers.dart';

const _recentRecordCount = 3;

/// 폴더 하나의 메인 화면 — 통계가 중심이고, 기록 목록은 최근 몇 건만 미리보기로 둔다.
class FolderDetailScreen extends ConsumerWidget {
  const FolderDetailScreen({super.key, required this.folderId});

  final String folderId;

  Future<void> _confirmAndDelete(
    BuildContext context,
    WidgetRef ref,
    String folderName,
  ) async {
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('"$folderName" 폴더를 삭제할까요?'),
        content: const Text('안의 기록이 모두 함께 삭제되고, 되돌릴 수 없습니다.'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('취소'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    await deleteFolderWithRecords(ref, folderId);
    if (context.mounted) context.go(RoutePaths.folders);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folder = ref.watch(folderByIdProvider(folderId));
    final activityType = ref.watch(activityTypeByIdProvider(folder.activityTypeId));
    final result = ref.watch(statsResultProvider(folderId));
    final filter = ref.watch(statsFilterControllerProvider(folderId));
    final topPatterns = ref.watch(
      topBestPatternsProvider(folderId, dayOfWeek: filter.dayOfWeek),
    );
    final records = ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];
    final recentRecords = records.take(_recentRecordCount).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(folder.name),
        actions: [
          CupertinoButton(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            minimumSize: Size.zero,
            onPressed: () => _confirmAndDelete(context, ref, folder.name),
            child: Icon(
              CupertinoIcons.trash,
              size: 22,
              color: CupertinoColors.secondaryLabel.resolveFrom(context),
            ),
          ),
          // Material/Android 고유의 원형 FAB 대신, iOS 관행대로 내비게이션 바에 "+"를 둔다.
          CupertinoButton(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            minimumSize: Size.zero,
            onPressed: () => context.push(RoutePaths.logEntry(folderId)),
            child: const Icon(CupertinoIcons.add_circled_solid, size: 26),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // "베스트"는 상세 화면의 요일/시간대 필터를 따라가지 않고, 폴더 리스트 카드와
          // 마찬가지로 항상 "오늘 요일" 데이터로 고정한다 — 실제로 퇴근길에 참고할 땐
          // 오늘 무슨 요일인지가 중요하지, 필터로 이것저것 골라보는 화면이 아니기 때문.
          TopRecommendationCard(
            folderId: folderId,
            activityType: activityType,
            dayOfWeek: DateTime.now().weekday,
          ),
          const SizedBox(height: 20),
          FilterSelector(folderId: folderId),
          const SizedBox(height: 16),
          ProbabilityResultCard(result: result),
          const SizedBox(height: 16),
          Text('요일별 확률', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 20),
          WeekdayProbabilityChart(folderId: folderId),
          const SizedBox(height: 24),
          Text('어디서 앉을까', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          BestPatternRankingView(entries: topPatterns, activityType: activityType),
          const SizedBox(height: 24),
          StationStatsSection(folderId: folderId),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('최근 기록', style: Theme.of(context).textTheme.titleMedium),
              TextButton(
                onPressed: () => context.push(RoutePaths.folderRecords(folderId)),
                child: const Text('전체보기'),
              ),
            ],
          ),
          if (recentRecords.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Text('아직 기록이 없습니다.'),
            )
          else
            for (final record in recentRecords)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: RecordListTile(
                  record: record,
                  activityType: activityType,
                  onTap: () => context.push(RoutePaths.recordEdit(folderId, record.id)),
                ),
              ),
        ],
      ),
    );
  }
}
