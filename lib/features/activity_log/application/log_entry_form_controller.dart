import 'package:collection/collection.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../activity_types/activity_type_registry.dart';
import '../../folders/application/folder_providers.dart';
import '../domain/activity_record.dart';
import 'activity_record_providers.dart';

part 'log_entry_form_controller.g.dart';

const _timestampKey = '_timestamp';
const _noteKey = '_note';

/// 기록 입력 폼의 상태. `fields` 값들과 함께 편집 가능한 시각을 [_timestampKey]로 담아둔다.
///
/// [recordId]가 있으면 그 기록을 그대로 불러와 수정 모드로 동작하고, 없으면 새 기록
/// 작성 모드다 — 이때는 착석 관련 필드만 기본값으로 초기화한 채 마지막 기록의 나머지
/// 필드(호선/칸/문 등)를 미리 채워서 반복 입력을 줄인다.
@riverpod
class LogEntryFormController extends _$LogEntryFormController {
  bool _didPrefillFromLastRecord = false;

  /// 새 기록 작성 중, 직전 기록에서 값을 미리 채웠는지 여부. 위젯이 이 값을
  /// [consumePrefillNotice]로 한 번만 읽어가 스낵바를 띄우는 데 쓴다.
  bool consumePrefillNotice() {
    final pending = _didPrefillFromLastRecord;
    _didPrefillFromLastRecord = false;
    return pending;
  }

  @override
  Map<String, dynamic> build(String folderId, {String? recordId}) {
    final folder = ref.watch(folderByIdProvider(folderId));
    final type = ref.watch(activityTypeByIdProvider(folder.activityTypeId));
    final records =
        ref.watch(activityRecordsStreamProvider(folderId)).value ?? const [];

    if (recordId != null) {
      final existing = records.firstWhereOrNull((r) => r.id == recordId);
      if (existing != null) {
        return {
          ...existing.fields,
          _timestampKey: existing.timestamp,
          _noteKey: existing.note ?? '',
        };
      }
      return {
        ...type.defaultFieldValues(folder),
        _timestampKey: DateTime.now(),
      };
    }

    // records는 최신순 정렬이므로 첫 번째가 마지막 기록이다.
    final lastRecord = records.firstOrNull;
    if (lastRecord == null) {
      return {
        ...type.defaultFieldValues(folder),
        _timestampKey: DateTime.now(),
      };
    }

    final prefill = Map<String, dynamic>.from(lastRecord.fields);
    for (final field in type.fieldSchema(folder)) {
      if (field.isOutcomeField || field.visibleOnlyWhenOutcomeTrue) {
        prefill[field.key] = type.defaultFieldValues(folder)[field.key];
      }
    }
    _didPrefillFromLastRecord = true;
    return {
      ...type.defaultFieldValues(folder),
      ...prefill,
      _timestampKey: DateTime.now(),
      _noteKey: '',
    };
  }

  DateTime get timestamp => state[_timestampKey] as DateTime;
  String get note => state[_noteKey] as String? ?? '';

  void setField(String key, dynamic value) {
    var next = {...state, key: value};

    final folder = ref.read(folderByIdProvider(folderId));
    final type = ref.read(activityTypeByIdProvider(folder.activityTypeId));
    final schema = type.fieldSchema(folder);

    // 이 필드에 옵션을 의존하는 다른 필드가 있으면, 더 이상 유효하지 않을 수 있는
    // 그 필드의 값을 초기화한다. 예: 호선을 바꾸면 이전 호선의 행선지는 지운다.
    for (final field in schema) {
      if (field.optionsDependOnFieldKey == key) {
        next = {...next, field.key: null};
      }
    }

    // 결과값이 true로 바뀌어서 "결과가 true일 때만 보이는" 필드가 이번에 처음
    // 드러나는 순간, copyValueFromFieldKey로 지정된 다른 필드의 현재 값을
    // 시작값으로 채워 넣는다. 예: "예상 대기시간"을 적어뒀으면 "실제 대기시간"이
    // 그 값에서 시작한다.
    if (key == type.outcomeFieldKey && value == true) {
      for (final field in schema) {
        final sourceKey = field.copyValueFromFieldKey;
        if (field.visibleOnlyWhenOutcomeTrue && sourceKey != null) {
          next = {...next, field.key: next[sourceKey]};
        }
      }
    }

    state = next;
  }

  void setTimestamp(DateTime timestamp) {
    state = {...state, _timestampKey: timestamp};
  }

  void setNote(String value) {
    state = {...state, _noteKey: value};
  }

  Future<void> submit() async {
    final folder = ref.read(folderByIdProvider(folderId));
    final fields = Map<String, dynamic>.from(state)
      ..remove(_timestampKey)
      ..remove(_noteKey);
    final repo = ref.read(activityRecordRepositoryProvider(folderId));
    final trimmedNote = note.trim();

    if (recordId != null) {
      await repo.updateRecord(
        ActivityRecord(
          id: recordId!,
          activityTypeId: folder.activityTypeId,
          timestamp: timestamp,
          fields: fields,
          note: trimmedNote.isEmpty ? null : trimmedNote,
        ),
      );
      return;
    }

    await repo.addRecord(
      ActivityRecord(
        id: '',
        activityTypeId: folder.activityTypeId,
        timestamp: timestamp,
        fields: fields,
        note: trimmedNote.isEmpty ? null : trimmedNote,
      ),
    );
  }
}
