import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/day_of_week.dart';
import '../../../../core/widgets/cupertino_searchable_picker.dart';
import '../../../../core/widgets/cupertino_select_row.dart';
import '../../application/stats_providers.dart';

/// 폴더 전체를 하나의 통계로 보여주되, 요일/시간대로만 좁혀볼 수 있게 한다.
/// 칸/문 같은 조건별 비교는 "베스트"/"어디서 앉을까"가 조합 순위로 이미 보여주므로
/// 여기서 개별 필드 조건까지 고르게 하지 않는다.
class FilterSelector extends ConsumerWidget {
  const FilterSelector({super.key, required this.folderId});

  final String folderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(statsFilterControllerProvider(folderId));
    final controller = ref.read(statsFilterControllerProvider(folderId).notifier);

    final dayOptions = [
      const CupertinoPickerOption<int?>(null, '전체'),
      for (var weekday = DateTime.monday; weekday <= DateTime.sunday; weekday++)
        CupertinoPickerOption<int?>(weekday, weekdayLabel(weekday)),
    ];
    final timeOptions = [
      const CupertinoPickerOption<int?>(null, '전체'),
      for (var minute = 0; minute < 24 * 60; minute += timeBucketMinutes)
        CupertinoPickerOption<int?>(minute, timeBucketLabel(minute)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: CupertinoSelectRow(
                label: '요일',
                valueLabel: filter.dayOfWeek == null ? '전체' : weekdayLabel(filter.dayOfWeek!),
                onTap: () async {
                  final result = await showCupertinoOptionSheet<int?>(
                    context: context,
                    title: '요일',
                    options: dayOptions,
                    currentValue: filter.dayOfWeek,
                  );
                  if (result != null) controller.setDayOfWeek(result.value);
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CupertinoSelectRow(
                label: '시간대',
                valueLabel: filter.timeBucket == null ? '전체' : timeBucketLabel(filter.timeBucket!),
                onTap: () async {
                  final result = await showCupertinoOptionSheet<int?>(
                    context: context,
                    title: '시간대',
                    options: timeOptions,
                    currentValue: filter.timeBucket,
                  );
                  if (result != null) controller.setTimeBucket(result.value);
                },
              ),
            ),
          ],
        ),
        if (filter.dayOfWeek != null || filter.timeBucket != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: controller.clear,
              child: const Text('필터 초기화'),
            ),
          ),
      ],
    );
  }
}
