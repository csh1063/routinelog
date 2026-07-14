import '../../../activity_types/activity_type.dart';
import '../domain/folder.dart';

/// 사용자가 만든 폴더 목록의 저장/조회를 추상화한다.
abstract class FolderRepository {
  Stream<List<Folder>> streamFolders();

  /// [customFieldSchema]/[resultLabel]은 "연구" 활동 유형처럼 폴더 생성 시
  /// 사용자가 직접 조건/결과 이름을 정의하는 경우에만 넘긴다.
  Future<Folder> createFolder({
    required String name,
    required String activityTypeId,
    List<ActivityFieldSchema>? customFieldSchema,
    String? resultLabel,
  });

  Future<void> deleteFolder(String folderId);
}
