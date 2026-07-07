import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../activity_types/activity_type_registry.dart';
import '../../../core/widgets/cupertino_labeled_field.dart';
import '../application/folder_providers.dart';

/// 폴더 이름을 입력받아 생성한다. 활동 유형은 v1에서는 등록된 첫 번째(지하철)로 잠겨있다 —
/// 나중에 활동 유형이 여러 개가 되면 이 자리에 선택 UI를 열어주면 된다.
class CreateFolderScreen extends ConsumerStatefulWidget {
  const CreateFolderScreen({super.key});

  @override
  ConsumerState<CreateFolderScreen> createState() => _CreateFolderScreenState();
}

class _CreateFolderScreenState extends ConsumerState<CreateFolderScreen> {
  final _controller = TextEditingController();
  bool _submitting = false;

  Future<void> _submit() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    setState(() => _submitting = true);
    final activityTypeId = ref.read(activityTypeRegistryProvider).first.id;
    await ref
        .read(folderRepositoryProvider)
        .createFolder(name: name, activityTypeId: activityTypeId);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activityType = ref.watch(activityTypeRegistryProvider).first;

    return Scaffold(
      appBar: AppBar(title: const Text('새 폴더')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CupertinoLabeledField(
            label: '폴더 이름',
            controller: _controller,
            autofocus: true,
            placeholder: '예: 퇴근',
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 24),
          Text('활동 유형', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Opacity(
            opacity: 0.6,
            child: Card(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: ListTile(
                leading: Icon(activityType.icon),
                title: Text(activityType.displayName),
                subtitle: const Text('지금은 지하철만 지원해요'),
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
