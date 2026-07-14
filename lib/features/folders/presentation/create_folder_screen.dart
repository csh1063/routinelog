import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../activity_types/activity_type.dart';
import '../../../activity_types/activity_type_registry.dart';
import '../../../activity_types/research/research_activity_type.dart';
import '../../../core/router/route_paths.dart';
import '../../../core/widgets/cupertino_labeled_field.dart';
import '../application/folder_providers.dart';
import 'widgets/research_condition_editor.dart';

/// 폴더 이름과 활동 유형을 입력받아 생성한다. 등록된 활동 유형이 하나뿐이면 선택
/// UI 없이 잠긴 카드로만 보여주고, 두 개 이상이면 탭해서 고를 수 있다.
class CreateFolderScreen extends ConsumerStatefulWidget {
  const CreateFolderScreen({super.key, this.startRecordAfterCreate = false});

  /// true면 "기록 추가하기" 흐름 중 폴더가 하나도 없어서 이 화면으로 온 경우다 —
  /// 폴더를 만들고 나면 홈으로 돌아가는 대신 바로 그 폴더의 기록 입력 폼으로 이어간다.
  final bool startRecordAfterCreate;

  @override
  ConsumerState<CreateFolderScreen> createState() => _CreateFolderScreenState();
}

class _CreateFolderScreenState extends ConsumerState<CreateFolderScreen> {
  final _controller = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _resultLabelController = TextEditingController();
  bool _submitting = false;
  String? _activityTypeId;
  bool _focusScheduled = false;

  /// "연구" 활동 유형일 때 사용자가 폴더 생성 화면에서 직접 정의한 조건들.
  final List<ActivityFieldSchema> _researchConditions = [];

  bool get _isResearchType =>
      _activityTypeId == const ResearchActivityType().id;

  @override
  void initState() {
    super.initState();
    _activityTypeId = ref.read(activityTypeRegistryProvider).first.id;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_focusScheduled) return;
    _focusScheduled = true;
    // 화면이 밀려 들어오는 전환 애니메이션과 키보드가 동시에 올라오면 움직임이
    // 어색해서, 전환이 끝난 다음에 포커스를 준다.
    final animation = ModalRoute.of(context)?.animation;
    if (animation == null || animation.isCompleted) {
      _nameFocusNode.requestFocus();
      return;
    }
    void onStatusChanged(AnimationStatus status) {
      if (status != AnimationStatus.completed) return;
      animation.removeStatusListener(onStatusChanged);
      _nameFocusNode.requestFocus();
    }

    animation.addStatusListener(onStatusChanged);
  }

  Future<void> _submit() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    if (_isResearchType &&
        (_researchConditions.isEmpty ||
            _resultLabelController.text.trim().isEmpty)) {
      return;
    }

    setState(() => _submitting = true);
    final folder = await ref
        .read(folderRepositoryProvider)
        .createFolder(
          name: name,
          activityTypeId: _activityTypeId!,
          customFieldSchema: _isResearchType ? _researchConditions : null,
          resultLabel: _isResearchType
              ? _resultLabelController.text.trim()
              : null,
        );
    if (!mounted) return;
    if (widget.startRecordAfterCreate) {
      context.pushReplacement(RoutePaths.logEntry(folder.id));
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _addResearchCondition() async {
    final schema = await ResearchConditionEditor.show(context);
    if (schema == null) return;
    setState(() => _researchConditions.add(schema));
  }

  String _conditionKindLabel(ActivityFieldSchema schema) {
    switch (schema.type) {
      case FieldType.boolean:
        return '참/거짓';
      case FieldType.singleSelect:
        return schema.options.map((o) => o.label).join(', ');
      case FieldType.integer:
      case FieldType.decimal:
        return '숫자';
      case FieldType.text:
        return '텍스트';
    }
  }

  Future<void> _pickActivityType(List<ActivityType> types) async {
    final selected = await showCupertinoModalPopup<String>(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('활동 유형'),
        actions: [
          for (final type in types)
            CupertinoActionSheetAction(
              onPressed: () => Navigator.of(context).pop(type.id),
              child: Text(type.displayName),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
      ),
    );
    if (selected == null) return;
    setState(() => _activityTypeId = selected);
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameFocusNode.dispose();
    _resultLabelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final types = ref.watch(activityTypeRegistryProvider);
    final activityType = types.firstWhere(
      (t) => t.id == _activityTypeId,
      orElse: () => types.first,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('새 폴더')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CupertinoLabeledField(
            label: '폴더 이름',
            controller: _controller,
            focusNode: _nameFocusNode,
            placeholder: '예: 퇴근',
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 24),
          Text('활동 유형', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (types.length > 1)
            GestureDetector(
              onTap: () => _pickActivityType(types),
              child: Card(
                child: ListTile(
                  leading: Icon(activityType.icon),
                  title: Text(activityType.displayName),
                  subtitle: const Text('탭해서 변경'),
                  trailing: const Icon(CupertinoIcons.chevron_down, size: 18),
                ),
              ),
            )
          else
            Opacity(
              opacity: 0.6,
              child: Card(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: ListTile(
                  leading: Icon(activityType.icon),
                  title: Text(activityType.displayName),
                  subtitle: const Text('지금은 이 활동 유형만 지원해요'),
                  trailing: const Icon(CupertinoIcons.lock_fill, size: 18),
                ),
              ),
            ),
          if (_isResearchType) ...[
            const SizedBox(height: 24),
            CupertinoLabeledField(
              label: '결과 이름',
              controller: _resultLabelController,
              placeholder: '예: 황금 추출, 딥워크 유지',
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('조건', style: Theme.of(context).textTheme.titleMedium),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: _addResearchCondition,
                  child: const Text('+ 조건 추가'),
                ),
              ],
            ),
            const SizedBox(height: 4),
            if (_researchConditions.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  '조건을 하나 이상 추가해야 폴더를 만들 수 있어요.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: CupertinoColors.secondaryLabel.resolveFrom(context),
                  ),
                ),
              )
            else
              for (var i = 0; i < _researchConditions.length; i++)
                Card(
                  child: ListTile(
                    title: Text(_researchConditions[i].label),
                    subtitle: Text(_conditionKindLabel(_researchConditions[i])),
                    trailing: CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () =>
                          setState(() => _researchConditions.removeAt(i)),
                      child: const Icon(
                        CupertinoIcons.xmark_circle_fill,
                        size: 20,
                      ),
                    ),
                  ),
                ),
          ],
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton.filled(
              borderRadius: BorderRadius.circular(14),
              onPressed: _submitting ? null : _submit,
              child: const Text('만들기'),
            ),
          ),
        ],
      ),
    );
  }
}
