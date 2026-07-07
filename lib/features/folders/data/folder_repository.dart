import '../domain/folder.dart';

/// 사용자가 만든 폴더 목록의 저장/조회를 추상화한다.
abstract class FolderRepository {
  Stream<List<Folder>> streamFolders();

  Future<Folder> createFolder({required String name, required String activityTypeId});

  Future<void> deleteFolder(String folderId);
}
