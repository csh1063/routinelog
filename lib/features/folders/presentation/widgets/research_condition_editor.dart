import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../activity_types/activity_type.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/cupertino_labeled_field.dart';

enum _ConditionKind { number, boolean, select }

/// "연구" 활동 유형의 폴더를 만들 때, 조건 하나(이름/타입/단위 또는 옵션)를 정의하는
/// 바텀시트. 단위는 별도 필드로 스키마에 두지 않고 "이름(단위)" 형태로 라벨에
/// 합쳐서 넣는다 — [ActivityFieldSchema]를 건드리지 않아도 되고, 사용자가 예시로
/// 든 "원두 량(g)" 표기와도 그대로 맞아떨어진다.
class ResearchConditionEditor extends StatefulWidget {
  const ResearchConditionEditor({super.key});

  static Future<ActivityFieldSchema?> show(BuildContext context) {
    return showCupertinoModalPopup<ActivityFieldSchema>(
      context: context,
      builder: (context) => const ResearchConditionEditor(),
    );
  }

  @override
  State<ResearchConditionEditor> createState() =>
      _ResearchConditionEditorState();
}

class _ResearchConditionEditorState extends State<ResearchConditionEditor> {
  final _nameController = TextEditingController();
  final _unitController = TextEditingController();
  final _optionsController = TextEditingController();
  _ConditionKind _kind = _ConditionKind.number;

  @override
  void dispose() {
    _nameController.dispose();
    _unitController.dispose();
    _optionsController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final key = 'cond_${DateTime.now().microsecondsSinceEpoch}';
    switch (_kind) {
      case _ConditionKind.number:
        final unit = _unitController.text.trim();
        Navigator.of(context).pop(
          ActivityFieldSchema(
            key: key,
            label: unit.isEmpty ? name : '$name($unit)',
            type: FieldType.integer,
            min: 0,
          ),
        );
      case _ConditionKind.boolean:
        Navigator.of(context).pop(
          ActivityFieldSchema(key: key, label: name, type: FieldType.boolean),
        );
      case _ConditionKind.select:
        final options = _optionsController.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .map((s) => FieldOption(s, s))
            .toList();
        if (options.isEmpty) return;
        Navigator.of(context).pop(
          ActivityFieldSchema(
            key: key,
            label: name,
            type: FieldType.singleSelect,
            options: options,
            allowCustomValue: true,
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Material 조상이 없으면 Text/세그먼트 라벨이 "Material에 넣으라"는 디버그
    // 폴백 스타일(빨간 글씨 + 밑줄)로 렌더진다 — 이 시트는 Scaffold 밖
    // (showCupertinoModalPopup)에 떠 있어서 명시적으로 감싸줘야 한다.
    return Material(
      type: MaterialType.transparency,
      child: Container(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
        ),
        decoration: const BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('조건 추가', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 16),
              CupertinoLabeledField(
                label: '조건 이름',
                controller: _nameController,
                autofocus: true,
                placeholder: '예: 분쇄도',
              ),
              const SizedBox(height: 12),
              CupertinoSlidingSegmentedControl<_ConditionKind>(
                groupValue: _kind,
                children: const {
                  _ConditionKind.number: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Text('숫자'),
                  ),
                  _ConditionKind.boolean: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Text('참/거짓'),
                  ),
                  _ConditionKind.select: Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Text('여러 옵션'),
                  ),
                },
                onValueChanged: (value) {
                  if (value == null) return;
                  setState(() => _kind = value);
                },
              ),
              const SizedBox(height: 12),
              if (_kind == _ConditionKind.number)
                CupertinoLabeledField(
                  label: '단위 (선택)',
                  controller: _unitController,
                  placeholder: '예: g, ml, click',
                ),
              if (_kind == _ConditionKind.select)
                CupertinoLabeledField(
                  label: '옵션 (쉼표로 구분)',
                  controller: _optionsController,
                  placeholder: '예: 약, 중, 강',
                ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(14),
                  onPressed: _submit,
                  child: const Text('추가'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
