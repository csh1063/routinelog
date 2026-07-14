import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../activity_types/activity_type_registry.dart';
import '../../../core/router/route_paths.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../folders/application/folder_providers.dart';
import '../../stats/application/stats_engine.dart';
import '../../stats/application/stats_providers.dart';
import '../../stats/presentation/widgets/filter_selector.dart';
import '../application/activity_record_providers.dart';
import '../domain/activity_record.dart';
import 'widgets/record_list_tile.dart';

/// 폴더의 전체 기록. [FolderDetailScreen]의 "최근 기록" 미리보기와 달리
/// 요일/시간대 필터로 좁혀보면서 전체를 확인할 수 있다.
class RecordListScreen extends ConsumerWidget {
  const RecordListScreen({super.key, required this.folderId});

  final String folderId;

  /// 폴더 삭제 확인과 같은 폼(iOS 스타일 알럿)을 그대로 쓴다.
  Future<bool> _confirmDelete(
    BuildContext context,
    ActivityRecord record,
  ) async {
    final timeLabel = DateFormat('MM/dd HH:mm').format(record.timestamp);
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('"$timeLabel" 기록을 삭제할까요?'),
        content: const Text('삭제하면 되돌릴 수 없습니다.'),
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
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync = ref.watch(activityRecordsStreamProvider(folderId));
    final folder = ref.watch(folderByIdProvider(folderId));
    final activityType = ref.watch(
      activityTypeByIdProvider(folder.activityTypeId),
    );
    final filter = ref.watch(statsFilterControllerProvider(folderId));

    return Scaffold(
      appBar: AppBar(title: Text('${folder.name} · 전체 기록')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FilterSelector(folderId: folderId),
            const SizedBox(height: 12),
            Expanded(
              child: AsyncValueView(
                value: recordsAsync,
                data: (records) {
                  final filtered = records
                      .where((r) => StatsEngine.matchesFilter(r, filter))
                      .toList();
                  if (filtered.isEmpty) {
                    return const Center(child: Text('조건에 맞는 기록이 없습니다.'));
                  }
                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => RecordListTile(
                      record: filtered[index],
                      activityType: activityType,
                      folder: folder,
                      onDelete: () async {
                        final confirmed = await _confirmDelete(
                          context,
                          filtered[index],
                        );
                        if (!confirmed) return;
                        await ref
                            .read(activityRecordRepositoryProvider(folderId))
                            .deleteRecord(filtered[index].id);
                      },
                      onTap: () => context.push(
                        RoutePaths.recordEdit(folderId, filtered[index].id),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
