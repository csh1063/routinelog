import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/day_of_week.dart';
import '../../../folders/domain/folder.dart';
import '../../domain/activity_record.dart';

class RecordListTile extends StatelessWidget {
  const RecordListTile({
    super.key,
    required this.record,
    required this.activityType,
    required this.folder,
    this.onDelete,
    this.onTap,
  });

  final ActivityRecord record;
  final ActivityType activityType;
  final Folder folder;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final seated = record.fields[activityType.outcomeFieldKey] == true;
    final nonOutcomeFields = activityType
        .fieldSchema(folder)
        .where((f) => !f.isOutcomeField)
        .toList();
    final categoryField = nonOutcomeFields
        .where((f) => f.type == FieldType.singleSelect)
        .firstOrNull;
    final categoryValue = categoryField == null
        ? activityType.id
        : '${record.fields[categoryField.key]}';
    final (background, accent) = AppColors.colorForCategory(categoryValue);

    final hasCarDoor =
        record.fields.containsKey('carNumber') &&
        record.fields.containsKey('doorNumber');
    final subtitleText = nonOutcomeFields
        .where((f) => !(hasCarDoor && f.key == 'doorNumber'))
        .map((f) {
          if (hasCarDoor && f.key == 'carNumber') {
            return '${record.fields['carNumber']}-${record.fields['doorNumber']}';
          }
          final value = record.fields[f.key];
          if (value == null || '$value'.trim().isEmpty) return null;
          return f.type == FieldType.singleSelect
              ? '$value'
              : '${f.label} $value';
        })
        .whereType<String>()
        .join(' · ');
    final dateLabel = DateFormat('MM/dd HH:mm').format(record.timestamp);
    final weekday = weekdayLabel(dayOfWeekOf(record.timestamp));
    final shadows = Theme.of(context).extension<AppShadows>()?.card;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: shadows,
      ),
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          onTap: onTap,
          leading: CircleAvatar(
            backgroundColor: background,
            child: Icon(
              seated
                  ? Icons.event_seat_rounded
                  : Icons.airline_seat_recline_normal_rounded,
              color: accent,
            ),
          ),
          title: Text(
            subtitleText,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text('$dateLabel ($weekday)'),
          trailing: onDelete == null
              ? null
              : CupertinoButton(
                  padding: const EdgeInsets.all(8),
                  minimumSize: Size.zero,
                  onPressed: onDelete,
                  child: Icon(
                    CupertinoIcons.trash,
                    size: 20,
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
        ),
      ),
    );
  }
}
