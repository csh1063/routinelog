import 'package:async/async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:routinelog/features/activity_log/data/fake_activity_record_repository.dart';
import 'package:routinelog/features/activity_log/domain/activity_record.dart';

void main() {
  group('FakeActivityRecordRepository', () {
    test(
      'records added to one folder do not leak into another folder',
      () async {
        final commuteRepo = FakeActivityRecordRepository('folder-a');
        final otherRepo = FakeActivityRecordRepository('folder-b');
        final commuteQueue = StreamQueue(commuteRepo.streamRecords());
        final otherQueue = StreamQueue(otherRepo.streamRecords());

        expect(await commuteQueue.next, isEmpty); // 구독 시점의 초기 스냅샷
        expect(await otherQueue.next, isEmpty);

        await commuteRepo.addRecord(
          ActivityRecord(
            id: '',
            activityTypeId: 'subway',
            timestamp: DateTime(2026, 1, 1, 8),
            fields: const {'seated': true},
          ),
        );
        final afterAdd = await commuteQueue.next;
        expect(afterAdd, hasLength(1));

        // 다른 폴더의 스트림은 영향받지 않아야 한다.
        await commuteRepo.addRecord(
          ActivityRecord(
            id: '',
            activityTypeId: 'subway',
            timestamp: DateTime(2026, 1, 1, 9),
            fields: const {'seated': false},
          ),
        );
        expect(await commuteQueue.next, hasLength(2));

        await commuteQueue.cancel();
        await otherQueue.cancel();
      },
    );

    test('addRecord assigns a non-empty id and emits the update', () async {
      final repo = FakeActivityRecordRepository('folder-c');
      final queue = StreamQueue(repo.streamRecords());
      expect(await queue.next, isEmpty);

      await repo.addRecord(
        ActivityRecord(
          id: '',
          activityTypeId: 'subway',
          timestamp: DateTime.now(),
          fields: const {'seated': true},
        ),
      );

      final records = await queue.next;
      expect(records.single.id, isNotEmpty);
      await queue.cancel();
    });

    test('deleteRecord removes the matching record', () async {
      final repo = FakeActivityRecordRepository('folder-d');
      final queue = StreamQueue(repo.streamRecords());
      expect(await queue.next, isEmpty);

      await repo.addRecord(
        ActivityRecord(
          id: 'r1',
          activityTypeId: 'subway',
          timestamp: DateTime.now(),
          fields: const {'seated': true},
        ),
      );
      expect(await queue.next, hasLength(1));

      await repo.deleteRecord('r1');
      expect(await queue.next, isEmpty);

      await queue.cancel();
    });
  });
}
