import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../activity_types/activity_type.dart';
import '../../../activity_types/activity_type_registry.dart';
import '../../../core/router/route_paths.dart';
import '../../../core/widgets/cupertino_labeled_field.dart';
import '../application/folder_providers.dart';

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
  bool _submitting = false;
  String? _activityTypeId;
  bool _focusScheduled = false;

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

    setState(() => _submitting = true);
    final folder = await ref
        .read(folderRepositoryProvider)
        .createFolder(name: name, activityTypeId: _activityTypeId!);
    if (!mounted) return;
    if (widget.startRecordAfterCreate) {
      context.pushReplacement(RoutePaths.logEntry(folder.id));
    } else {
      Navigator.of(context).pop();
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
