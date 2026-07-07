import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/activity_record_repository.dart';
import '../data/fake_activity_record_repository.dart';
import '../domain/activity_record.dart';

part 'activity_record_providers.g.dart';

/// 앱 컨셉/기능이 아직 확정되지 않은 단계라 실제 백엔드 없이 인메모리 구현만 쓴다.
/// [FakeActivityRecordRepository]는 폴더 id별 static 저장소를 공유하므로 이 프로바이더가
/// 다시 만들어져도 데이터는 유지된다.
@riverpod
ActivityRecordRepository activityRecordRepository(Ref ref, String folderId) {
  return FakeActivityRecordRepository(folderId);
}

@riverpod
Stream<List<ActivityRecord>> activityRecordsStream(Ref ref, String folderId) {
  return ref.watch(activityRecordRepositoryProvider(folderId)).streamRecords();
}
