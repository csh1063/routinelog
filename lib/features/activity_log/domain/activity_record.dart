import 'package:freezed_annotation/freezed_annotation.dart';

part 'activity_record.freezed.dart';
part 'activity_record.g.dart';

/// 모든 활동 유형에 공통으로 쓰이는 제네릭 기록 하나.
///
/// [fields]는 활동 유형별로 다른 속성(지하철이면 line/carNumber/doorNumber/seated)을
/// 담는 유연한 맵이다 — 새 활동 유형을 추가해도 이 모델 자체는 바뀌지 않는다.
/// 요일/시간대는 저장하지 않고 [timestamp]에서 그때그때 파생시킨다([dayOfWeekOf], [timeBucketOf]).
@freezed
abstract class ActivityRecord with _$ActivityRecord {
  const factory ActivityRecord({
    required String id,
    required String activityTypeId,
    required DateTime timestamp,
    required Map<String, dynamic> fields,

    /// 이 기록에 대한 자유 메모("고찰") — 모든 활동 유형에 공통으로 붙는
    /// 선택적 필드라 [ActivityFieldSchema]가 아니라 여기 직접 둔다.
    String? note,
  }) = _ActivityRecord;

  factory ActivityRecord.fromJson(Map<String, dynamic> json) =>
      _$ActivityRecordFromJson(json);
}
