import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../activity_types/activity_type_registry.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/day_of_week.dart';
import '../../../core/widgets/cupertino_labeled_field.dart';
import '../../../core/widgets/top_banner.dart';
import '../../folders/application/folder_providers.dart';
import '../application/log_entry_form_controller.dart';
import 'widgets/dynamic_field_input.dart';

class LogEntryFormScreen extends ConsumerWidget {
  const LogEntryFormScreen({super.key, required this.folderId, this.recordId});

  final String folderId;

  /// null이면 새 기록 작성, 값이 있으면 그 기록을 불러와 수정하는 모드다.
  final String? recordId;

  bool get _isEditing => recordId != null;

  Future<DateTime?> _showCupertinoDateTimePicker(
    BuildContext context, {
    required CupertinoDatePickerMode mode,
    required DateTime initialDateTime,
  }) {
    var selected = initialDateTime;
    return showCupertinoModalPopup<DateTime>(
      context: context,
      // Material 조상이 없으면 "완료" 버튼의 Text가 "Material에 넣으라"는 디버그
      // 폴백 스타일(빨간 글씨 + 밑줄)로 렌더진다 — 이 시트는 Scaffold 밖
      // (showCupertinoModalPopup)에 떠 있어서 명시적으로 감싸줘야 한다.
      builder: (context) => Material(
        type: MaterialType.transparency,
        child: Container(
          height: 300,
          decoration: BoxDecoration(
            color: CupertinoColors.systemBackground.resolveFrom(context),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: CupertinoButton(
                      onPressed: () => Navigator.of(context).pop(selected),
                      child: const Text('완료'),
                    ),
                  ),
                ),
                Expanded(
                  child: CupertinoDatePicker(
                    mode: mode,
                    initialDateTime: initialDateTime,
                    maximumDate: mode == CupertinoDatePickerMode.date
                        ? DateTime.now()
                        : null,
                    minimumDate: mode == CupertinoDatePickerMode.date
                        ? DateTime.now().subtract(const Duration(days: 365))
                        : null,
                    onDateTimeChanged: (value) => selected = value,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickTime(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(
      logEntryFormControllerProvider(folderId, recordId: recordId).notifier,
    );
    final current = controller.timestamp;

    final picked = await _showCupertinoDateTimePicker(
      context,
      mode: CupertinoDatePickerMode.time,
      initialDateTime: current,
    );
    if (picked == null) return;

    controller.setTimestamp(
      DateTime(
        current.year,
        current.month,
        current.day,
        picked.hour,
        picked.minute,
      ),
    );
  }

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(
      logEntryFormControllerProvider(folderId, recordId: recordId).notifier,
    );
    final current = controller.timestamp;

    final picked = await _showCupertinoDateTimePicker(
      context,
      mode: CupertinoDatePickerMode.date,
      initialDateTime: current,
    );
    if (picked == null) return;

    controller.setTimestamp(
      DateTime(
        picked.year,
        picked.month,
        picked.day,
        current.hour,
        current.minute,
      ),
    );
  }

  Future<void> _submit(BuildContext context, WidgetRef ref) async {
    await ref
        .read(
          logEntryFormControllerProvider(folderId, recordId: recordId).notifier,
        )
        .submit();
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folder = ref.watch(folderByIdProvider(folderId));
    final activityType = ref.watch(
      activityTypeByIdProvider(folder.activityTypeId),
    );
    final formState = ref.watch(
      logEntryFormControllerProvider(folderId, recordId: recordId),
    );
    final controller = ref.read(
      logEntryFormControllerProvider(folderId, recordId: recordId).notifier,
    );

    final shouldShowPrefillNotice =
        !_isEditing && controller.consumePrefillNotice();
    if (shouldShowPrefillNotice) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        showTopBanner(context, '최근 기록을 불러왔어요');
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditing ? '${folder.name} 기록 수정' : '${folder.name} 기록 추가',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _TimestampCard(
            timestamp: controller.timestamp,
            onTapTime: () => _pickTime(context, ref),
            onTapDate: () => _pickDate(context, ref),
          ),
          const SizedBox(height: 20),
          for (final schema in activityType.fieldSchema(folder))
            if (!schema.visibleOnlyWhenOutcomeTrue ||
                formState[activityType.outcomeFieldKey] == true)
              DynamicFieldInput(
                schema: schema,
                value: formState[schema.key],
                dependencyValue: schema.optionsDependOnFieldKey == null
                    ? null
                    : formState[schema.optionsDependOnFieldKey],
                onChanged: (value) => controller.setField(schema.key, value),
              ),
          const SizedBox(height: 20),
          CupertinoLabeledField(
            label: '메모',
            initialValue: controller.note,
            placeholder: '이번 기록에 대해 남기고 싶은 생각이 있으면 적어보세요',
            maxLines: 4,
            onChanged: controller.setNote,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton.filled(
              borderRadius: BorderRadius.circular(14),
              onPressed: () => _submit(context, ref),
              child: Text(_isEditing ? '수정 완료' : '저장'),
            ),
          ),
        ],
      ),
    );
  }
}

/// 탑승 시각 입력 — 실제로 거의 항상 "오늘"이라 시간을 크고 먼저 보여주고,
/// 날짜는 아래에 작은 보조 컨트롤로 둔다.
class _TimestampCard extends StatelessWidget {
  const _TimestampCard({
    required this.timestamp,
    required this.onTapTime,
    required this.onTapDate,
  });

  final DateTime timestamp;
  final VoidCallback onTapTime;
  final VoidCallback onTapDate;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.skyBlue,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.outline, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '탑승 시각',
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: Colors.black54),
            ),
            const SizedBox(height: 6),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTapTime,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Text(
                      DateFormat('HH:mm').format(timestamp),
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      CupertinoIcons.chevron_down,
                      size: 18,
                      color: Colors.black45,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 4),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTapDate,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.calendar,
                      size: 14,
                      color: Colors.black45,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${DateFormat('yyyy-MM-dd').format(timestamp)} '
                      '(${weekdayLabel(dayOfWeekOf(timestamp))})',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
