import 'package:freezed_annotation/freezed_annotation.dart';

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
  }) = _Folder;

  factory Folder.fromJson(Map<String, dynamic> json) => _$FolderFromJson(json);
}
