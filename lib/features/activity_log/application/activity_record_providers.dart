import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/activity_record_repository.dart';
import '../data/sqlite_activity_record_repository.dart';
import '../domain/activity_record.dart';

part 'activity_record_providers.g.dart';

/// 기기 로컬 SQLite에 저장하는 구현을 쓴다([SqliteActivityRecordRepository]).
/// 폴더 id별 static 캐시를 공유하므로 이 프로바이더가 다시 만들어져도 데이터는
/// 유지되고, SQLite 덕분에 앱을 완전히 종료해도 남아있다.
@riverpod
ActivityRecordRepository activityRecordRepository(Ref ref, String folderId) {
  return SqliteActivityRecordRepository(folderId);
}

@riverpod
Stream<List<ActivityRecord>> activityRecordsStream(Ref ref, String folderId) {
  return ref.watch(activityRecordRepositoryProvider(folderId)).streamRecords();
}
