import '../domain/activity_record.dart';

/// 특정 폴더에 속한 기록의 저장/조회를 추상화한다. 구현체는 하나의 폴더에 스코프돼
/// 생성된다(생성자에 folderId를 받음) — 실제 백엔드가 없어도
/// [FakeActivityRecordRepository]로 폼/목록/통계 화면을 전부 실행/테스트할 수 있다.
abstract class ActivityRecordRepository {
  Stream<List<ActivityRecord>> streamRecords();

  Future<void> addRecord(ActivityRecord record);

  Future<void> updateRecord(ActivityRecord record);

  Future<void> deleteRecord(String recordId);
}
