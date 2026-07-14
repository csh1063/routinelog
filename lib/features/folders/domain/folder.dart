import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../activity_types/activity_type.dart';

part 'folder.freezed.dart';
part 'folder.g.dart';

/// 사용자가 직접 만드는 이름 있는 기록 묶음 (예: "퇴근").
///
/// 지하철 외 다른 반복 행동을 추가할 때도 폴더가 활동 유형([activityTypeId])을
/// 가리키기만 하면 되므로, 폴더 자체는 활동 유형에 상관없이 재사용된다.
@freezed
abstract class Folder with _$Folder {
  const factory Folder({
    required String id,
    required String name,
    required String activityTypeId,
    required DateTime createdAt,

    /// "연구" 활동 유형처럼 폴더 생성 시 사용자가 직접 정의한 조건 스키마.
    /// 지하철/카페 웨이팅처럼 코드에 고정된 스키마를 쓰는 활동 유형에서는 null이다.
    /// [Folder]는 JSON 직렬화를 실제로 쓰지 않아(SQLite repository가 컬럼을 직접
    /// 다룸) fromJson/toJson 생성에서는 제외한다.
    // ignore: invalid_annotation_target
    @JsonKey(includeFromJson: false, includeToJson: false)
    List<ActivityFieldSchema>? customFieldSchema,

    /// "연구" 활동 유형에서 사용자가 직접 지은 결과값 이름(예: "황금 추출").
    // ignore: invalid_annotation_target
    @JsonKey(includeFromJson: false, includeToJson: false) String? resultLabel,
  }) = _Folder;

  factory Folder.fromJson(Map<String, dynamic> json) => _$FolderFromJson(json);
}
