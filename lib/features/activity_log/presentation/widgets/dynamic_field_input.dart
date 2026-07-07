import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/cupertino_labeled_field.dart';
import '../../../../core/widgets/cupertino_searchable_picker.dart';
import '../../../../core/widgets/cupertino_select_row.dart';

const _customValueSentinel = '__custom__';

/// [ActivityFieldSchema.type]에 따라 알맞은 입력 위젯을 그려주는 제네릭 폼 필드.
/// 새 활동 유형을 추가해도 이 위젯은 그대로 재사용된다.
class DynamicFieldInput extends StatelessWidget {
  const DynamicFieldInput({
    super.key,
    required this.schema,
    required this.value,
    required this.onChanged,
    this.dependencyValue,
  });

  final ActivityFieldSchema schema;
  final dynamic value;
  final ValueChanged<dynamic> onChanged;

  /// [schema.optionsDependOnFieldKey]가 가리키는 다른 필드의 현재 값.
  /// 호출자(폼 화면)가 전체 폼 상태에서 찾아 넘겨준다 — 이 위젯은 폼 상태 자체를 모른다.
  final dynamic dependencyValue;

  @override
  Widget build(BuildContext context) {
    switch (schema.type) {
      case FieldType.boolean:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: Text(schema.label, style: Theme.of(context).textTheme.bodyLarge),
              ),
              CupertinoSwitch(
                value: value == true,
                onChanged: onChanged,
                activeTrackColor: AppColors.mintAccent,
              ),
            ],
          ),
        );
      case FieldType.singleSelect:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _SingleSelectInput(
            schema: schema,
            value: value,
            onChanged: onChanged,
            dependencyValue: dependencyValue,
          ),
        );
      case FieldType.integer:
      case FieldType.decimal:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _NumberStepperInput(schema: schema, value: value, onChanged: onChanged),
        );
      case FieldType.text:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: CupertinoLabeledField(
            label: schema.label,
            initialValue: value as String? ?? '',
            onChanged: onChanged,
          ),
        );
    }
  }
}

class _SingleSelectInput extends StatelessWidget {
  const _SingleSelectInput({
    required this.schema,
    required this.value,
    required this.onChanged,
    this.dependencyValue,
  });

  final ActivityFieldSchema schema;
  final dynamic value;
  final ValueChanged<dynamic> onChanged;
  final dynamic dependencyValue;

  /// 의존하는 필드가 설정돼 있으면 그 값에 맞는 선택지를, 아니면 고정 선택지를 쓴다.
  List<FieldOption> get _effectiveOptions {
    if (schema.optionsDependOnFieldKey == null) return schema.options;
    return schema.optionsByDependencyValue?['$dependencyValue'] ?? const [];
  }

  Future<void> _promptCustomValue(BuildContext context) async {
    final controller = TextEditingController();
    final result = await showCupertinoDialog<String>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('${schema.label} 직접 입력'),
        content: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: CupertinoTextField(
            controller: controller,
            autofocus: true,
            decoration: BoxDecoration(
              color: CupertinoColors.systemGrey6.resolveFrom(context),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('취소'),
          ),
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: const Text('확인'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) onChanged(result);
  }

  @override
  Widget build(BuildContext context) {
    final options = _effectiveOptions;
    final knownValues = options.map((o) => o.value).toSet();
    // 빈 문자열은 "아직 값 없음"으로 취급한다 — 그래야 옵션이 하나도 없는 필드(예: 행선지)의
    // 기본값이 픽커에 빈 라벨 항목으로 나타나지 않는다.
    final hasValue = value != null && (value as String).isNotEmpty;
    final isCustomCurrentValue = hasValue && !knownValues.contains(value);

    final pickerOptions = [
      ...options.map((o) => CupertinoPickerOption<String>(o.value, o.label)),
      if (isCustomCurrentValue) CupertinoPickerOption<String>(value as String, value as String),
      if (schema.allowCustomValue)
        const CupertinoPickerOption<String>(_customValueSentinel, '직접 입력...'),
    ];
    final currentOption = hasValue
        ? pickerOptions.firstWhere(
            (o) => o.value == value,
            orElse: () => pickerOptions.first,
          )
        : (pickerOptions.isEmpty
              ? const CupertinoPickerOption<String>('', '')
              : pickerOptions.first);

    return CupertinoSelectRow(
      label: schema.label,
      valueLabel: hasValue ? currentOption.label : '선택 안 함',
      onTap: pickerOptions.isEmpty
          ? () {}
          : () async {
              final result = await showCupertinoOptionSheet<String>(
                context: context,
                title: schema.label,
                options: pickerOptions,
                currentValue: hasValue ? value as String : pickerOptions.first.value,
              );
              if (result == null) return;
              if (result.value == _customValueSentinel) {
                if (context.mounted) await _promptCustomValue(context);
              } else {
                onChanged(result.value);
              }
            },
    );
  }
}

class _NumberStepperInput extends StatelessWidget {
  const _NumberStepperInput({
    required this.schema,
    required this.value,
    required this.onChanged,
  });

  final ActivityFieldSchema schema;
  final dynamic value;
  final ValueChanged<dynamic> onChanged;

  num get _current => (value as num?) ?? schema.min ?? 0;

  void _step(int direction) {
    final step = schema.type == FieldType.decimal ? 0.1 : 1;
    var next = _current + (step * direction);
    if (schema.min != null && next < schema.min!) next = schema.min!;
    if (schema.max != null && next > schema.max!) next = schema.max!;
    onChanged(schema.type == FieldType.integer ? next.toInt() : next);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6.resolveFrom(context),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(schema.label, style: Theme.of(context).textTheme.bodyLarge),
          ),
          CupertinoButton(
            padding: const EdgeInsets.all(6),
            minimumSize: Size.zero,
            onPressed: () => _step(-1),
            child: Icon(
              CupertinoIcons.minus_circle,
              size: 26,
              color: CupertinoColors.systemGrey.resolveFrom(context),
            ),
          ),
          SizedBox(
            width: 32,
            child: Text(
              '$_current',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          CupertinoButton(
            padding: const EdgeInsets.all(6),
            minimumSize: Size.zero,
            onPressed: () => _step(1),
            child: Icon(
              CupertinoIcons.plus_circle,
              size: 26,
              color: CupertinoColors.systemGrey.resolveFrom(context),
            ),
          ),
        ],
      ),
    );
  }
}
