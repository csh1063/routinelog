import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../activity_log/application/activity_record_providers.dart';
import '../data/folder_repository.dart';
import '../data/sqlite_folder_repository.dart';
import '../domain/folder.dart';

part 'folder_providers.g.dart';

/// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteFolderRepository]) — 아직 서버
/// 백엔드가 없어서 우선 로컬에만 남기고, 나중에 옮기게 되면 이 프로바이더만
/// 원격 구현체로 바꾸면 된다. keepAlive로 앱 생명주기 내내 같은 인스턴스를
/// 유지해 만든 폴더가 화면 전환 중에 사라지지 않게 한다.
@Riverpod(keepAlive: true)
FolderRepository folderRepository(Ref ref) {
  return SqliteFolderRepository();
}

@riverpod
Stream<List<Folder>> foldersStream(Ref ref) {
  return ref.watch(folderRepositoryProvider).streamFolders();
}

@riverpod
Folder folderById(Ref ref, String folderId) {
  final folders = ref.watch(foldersStreamProvider).value ?? const [];
  return folders.firstWhere(
    (f) => f.id == folderId,
    orElse: () => throw ArgumentError('Unknown folder id: $folderId'),
  );
}

/// 폴더를 지울 때 그 안의 기록도 함께 지운다 — 그렇지 않으면 폴더는 사라져도
/// 기록 저장소에는 고아 데이터가 남는다.
Future<void> deleteFolderWithRecords(WidgetRef ref, String folderId) async {
  final recordRepo = ref.read(activityRecordRepositoryProvider(folderId));
  final records = await ref.read(
    activityRecordsStreamProvider(folderId).future,
  );
  for (final record in records) {
    await recordRepo.deleteRecord(record.id);
  }
  await ref.read(folderRepositoryProvider).deleteFolder(folderId);
}
