import 'dart:async';

import '../../../activity_types/activity_type.dart';
import '../domain/folder.dart';
import 'folder_repository.dart';

/// 앱 기본 구현(테스트 포함)으로 쓰는 인메모리 구현. "퇴근" 샘플 폴더를 하나 시드해둔다.
class FakeFolderRepository implements FolderRepository {
  FakeFolderRepository({List<Folder>? seed}) : _folders = seed ?? _sampleSeed();

  static const demoCommuteFolderId = 'commute-demo';

  final List<Folder> _folders;
  final _controller = StreamController<List<Folder>>.broadcast();

  static List<Folder> _sampleSeed() {
    return [
      Folder(
        id: demoCommuteFolderId,
        name: '퇴근',
        activityTypeId: 'subway',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }

  List<Folder> _sorted() =>
      [..._folders]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  void _emit() => _controller.add(_sorted());

  @override
  Stream<List<Folder>> streamFolders() {
    // broadcast stream은 새 구독자에게 과거 이벤트를 다시 보내주지 않으므로,
    // Stream.multi로 구독 시점의 현재 상태를 동기적으로 먼저 내보낸다.
    return Stream.multi((controller) {
      controller.add(_sorted());
      final subscription = _controller.stream.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  @override
  Future<Folder> createFolder({
    required String name,
    required String activityTypeId,
    List<ActivityFieldSchema>? customFieldSchema,
    String? resultLabel,
  }) async {
    final folder = Folder(
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      name: name,
      activityTypeId: activityTypeId,
      createdAt: DateTime.now(),
      customFieldSchema: customFieldSchema,
      resultLabel: resultLabel,
    );
    _folders.add(folder);
    _emit();
    return folder;
  }

  @override
  Future<void> deleteFolder(String folderId) async {
    _folders.removeWhere((f) => f.id == folderId);
    _emit();
  }
}
