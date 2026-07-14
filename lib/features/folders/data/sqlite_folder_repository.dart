import 'dart:async';
import 'dart:convert';

import '../../../activity_types/activity_type.dart';
import '../../../core/database/app_database.dart';
import '../domain/folder.dart';
import 'folder_repository.dart';

/// [FolderRepository]의 실제 저장 구현 — 기기 로컬 SQLite에 저장해서 앱을 완전히
/// 종료해도 데이터가 남는다. 화면 쪽은 이 클래스가 [FakeFolderRepository]를
/// 대체한다는 사실을 몰라도 되도록 인터페이스만 바라본다.
///
/// [FakeFolderRepository]와 동일하게 static 캐시 + 브로드캐스트 스트림으로 반응형
/// 조회를 구현한다 — 차이는 쓰기 작업마다 SQLite에도 함께 반영(write-through)한다는
/// 점뿐이다. 캐시는 DB에서 최초 1회 비동기로 채워지므로(_hydrate), 구독 시점에
/// 아직 로딩 전이면 빈 리스트를 먼저 내보낸 뒤 로딩이 끝나는 대로 갱신된다.
class SqliteFolderRepository implements FolderRepository {
  SqliteFolderRepository() {
    _hydrate();
  }

  static List<Folder>? _cache;
  static Future<void>? _hydrating;
  static final _controller = StreamController<List<Folder>>.broadcast();

  Future<void> _hydrate() {
    return _hydrating ??= () async {
      final db = await AppDatabase.instance();
      final rows = await db.query('folders');
      _cache = rows.map(_fromRow).toList();
      _emit();
    }();
  }

  static Folder _fromRow(Map<String, Object?> row) => Folder(
    id: row['id'] as String,
    name: row['name'] as String,
    activityTypeId: row['activity_type_id'] as String,
    createdAt: DateTime.fromMillisecondsSinceEpoch(row['created_at'] as int),
    customFieldSchema: _decodeSchema(row['custom_field_schema'] as String?),
    resultLabel: row['result_label'] as String?,
  );

  static List<ActivityFieldSchema>? _decodeSchema(String? json) {
    if (json == null) return null;
    final decoded = jsonDecode(json) as List<dynamic>;
    return decoded
        .map((e) => ActivityFieldSchema.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Map<String, Object?> _toRow(Folder folder) => {
    'id': folder.id,
    'name': folder.name,
    'activity_type_id': folder.activityTypeId,
    'created_at': folder.createdAt.millisecondsSinceEpoch,
    'custom_field_schema': folder.customFieldSchema == null
        ? null
        : jsonEncode(folder.customFieldSchema!.map((f) => f.toJson()).toList()),
    'result_label': folder.resultLabel,
  };

  List<Folder> _sorted() =>
      [...(_cache ?? const [])]
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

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
    await _hydrate();
    final folder = Folder(
      id: 'local-${DateTime.now().microsecondsSinceEpoch}',
      name: name,
      activityTypeId: activityTypeId,
      createdAt: DateTime.now(),
      customFieldSchema: customFieldSchema,
      resultLabel: resultLabel,
    );
    final db = await AppDatabase.instance();
    await db.insert('folders', _toRow(folder));
    _cache = [...(_cache ?? const []), folder];
    _emit();
    return folder;
  }

  @override
  Future<void> deleteFolder(String folderId) async {
    await _hydrate();
    final db = await AppDatabase.instance();
    await db.delete('folders', where: 'id = ?', whereArgs: [folderId]);
    _cache = (_cache ?? const []).where((f) => f.id != folderId).toList();
    _emit();
  }
}
