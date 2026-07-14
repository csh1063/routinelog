import 'dart:async';
import 'dart:convert';

import '../../../core/database/app_database.dart';
import '../domain/activity_record.dart';
import 'activity_record_repository.dart';

/// [ActivityRecordRepository]의 실제 저장 구현 — 기기 로컬 SQLite에 저장한다.
/// [FakeActivityRecordRepository]와 마찬가지로 폴더 id별 static 캐시 + 브로드캐스트
/// 스트림으로 반응형 조회를 구현하고, 쓰기 작업마다 SQLite에도 함께 반영한다.
///
/// [ActivityRecord.fields]는 활동 유형마다 모양이 다른 유연한 맵이라 고정 컬럼으로
/// 쪼개지 않고 JSON 문자열 그대로 저장한다 — 새 활동 유형을 추가해도 테이블
/// 마이그레이션이 필요 없다.
class SqliteActivityRecordRepository implements ActivityRecordRepository {
  SqliteActivityRecordRepository(this.folderId) {
    _hydrate();
  }

  final String folderId;

  static final Map<String, List<ActivityRecord>> _cache = {};
  static final Map<String, Future<void>> _hydrating = {};
  static final Map<String, StreamController<List<ActivityRecord>>>
  _controllers = {};

  StreamController<List<ActivityRecord>> get _controller => _controllers
      .putIfAbsent(folderId, StreamController<List<ActivityRecord>>.broadcast);

  Future<void> _hydrate() {
    return _hydrating.putIfAbsent(folderId, () async {
      final db = await AppDatabase.instance();
      final rows = await db.query(
        'activity_records',
        where: 'folder_id = ?',
        whereArgs: [folderId],
      );
      _cache[folderId] = rows.map(_fromRow).toList();
      _emit();
    });
  }

  static ActivityRecord _fromRow(Map<String, Object?> row) => ActivityRecord(
    id: row['id'] as String,
    activityTypeId: row['activity_type_id'] as String,
    timestamp: DateTime.fromMillisecondsSinceEpoch(row['timestamp'] as int),
    fields: jsonDecode(row['fields'] as String) as Map<String, dynamic>,
    note: row['note'] as String?,
  );

  Map<String, Object?> _toRow(ActivityRecord record) => {
    'id': record.id,
    'folder_id': folderId,
    'activity_type_id': record.activityTypeId,
    'timestamp': record.timestamp.millisecondsSinceEpoch,
    'fields': jsonEncode(record.fields),
    'note': record.note,
  };

  List<ActivityRecord> _records() => _cache[folderId] ?? const [];

  List<ActivityRecord> _sorted() =>
      [..._records()]..sort((a, b) => b.timestamp.compareTo(a.timestamp));

  void _emit() => _controller.add(_sorted());

  @override
  Stream<List<ActivityRecord>> streamRecords() {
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
  Future<void> addRecord(ActivityRecord record) async {
    await _hydrate();
    final id = record.id.isEmpty
        ? 'local-${DateTime.now().microsecondsSinceEpoch}'
        : record.id;
    final saved = record.copyWith(id: id);
    final db = await AppDatabase.instance();
    await db.insert('activity_records', _toRow(saved));
    _cache[folderId] = [..._records(), saved];
    _emit();
  }

  @override
  Future<void> updateRecord(ActivityRecord record) async {
    await _hydrate();
    final db = await AppDatabase.instance();
    await db.update(
      'activity_records',
      _toRow(record),
      where: 'id = ?',
      whereArgs: [record.id],
    );
    final records = _records();
    final index = records.indexWhere((r) => r.id == record.id);
    _cache[folderId] = index == -1
        ? [...records, record]
        : ([...records]..[index] = record);
    _emit();
  }

  @override
  Future<void> deleteRecord(String recordId) async {
    await _hydrate();
    final db = await AppDatabase.instance();
    await db.delete('activity_records', where: 'id = ?', whereArgs: [recordId]);
    _cache[folderId] = _records().where((r) => r.id != recordId).toList();
    _emit();
  }
}
