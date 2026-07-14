import 'dart:async';
import 'dart:math';

import '../../folders/data/fake_folder_repository.dart';
import '../domain/activity_record.dart';
import 'activity_record_repository.dart';

/// 앱 기본 구현(테스트 포함)으로 쓰는 인메모리 구현.
/// 폴더 하나에 스코프돼 생성된다. 데모용 "퇴근" 폴더에는 샘플 데이터를 시드해서
/// 통계/랭킹 화면을 바로 확인할 수 있게 한다.
///
/// 저장소 자체는 `folderId`별 정적 맵으로 공유된다 — Riverpod family 프로바이더가
/// 매번 새 인스턴스를 만들어도 같은 폴더면 항상 같은 데이터를 보게 하기 위함이다.
class FakeActivityRecordRepository implements ActivityRecordRepository {
  FakeActivityRecordRepository(this.folderId) {
    _store.putIfAbsent(folderId, () => _seedFor(folderId));
    _controllers.putIfAbsent(
      folderId,
      StreamController<List<ActivityRecord>>.broadcast,
    );
  }

  final String folderId;

  static final Map<String, List<ActivityRecord>> _store = {};
  static final Map<String, StreamController<List<ActivityRecord>>>
  _controllers = {};

  /// 최근 3개월치 "선릉역 → 수인분당선 인천행 → 구성역 방면" 퇴근 기록을 흉내낸다.
  /// 평일은 매일, 토요일은 가끔(35%), 일요일은 전혀 없음 — 실제 통근 패턴에 가깝게.
  /// 18:30~19:00 사이 랜덤 시각, 착석 여부/앉은 역은 랜덤이라 "베스트"/랭킹 화면을
  /// 바로 확인할 수 있을 만큼 표본이 쌓인다.
  static List<ActivityRecord> _seedFor(String folderId) {
    if (folderId != FakeFolderRepository.demoCommuteFolderId) return [];

    final random = Random(20260704);
    const seatedStationPool = [
      '한티역',
      '도곡역',
      '구룡역',
      '개포동역',
      '대모산입구역',
      '정자역',
      '미금역',
      '오리역',
      '죽전역',
      '보정역',
      '구성역',
    ];

    final records = <ActivityRecord>[];
    final today = DateTime.now();
    var seedId = 0;
    for (var daysAgo = 90; daysAgo >= 1; daysAgo--) {
      final date = today.subtract(Duration(days: daysAgo));
      final weekday = date.weekday;
      if (weekday == DateTime.sunday) continue;
      if (weekday == DateTime.saturday && random.nextDouble() >= 0.35) continue;

      final totalMinutes = 30 + random.nextInt(31); // 18:30 ~ 19:00
      final hour = 18 + totalMinutes ~/ 60;
      final minute = totalMinutes % 60;
      final seated = random.nextBool();

      records.add(
        ActivityRecord(
          id: 'seed-${seedId++}',
          activityTypeId: 'subway',
          timestamp: DateTime(date.year, date.month, date.day, hour, minute),
          fields: {
            'line': '수인분당선',
            'direction': '인천행',
            'carNumber': 4,
            'doorNumber': 2,
            'boardingStation': '선릉역',
            'seated': seated,
            if (seated)
              'seatedStation':
                  seatedStationPool[random.nextInt(seatedStationPool.length)],
          },
        ),
      );
    }
    return records;
  }

  List<ActivityRecord> get _records => _store[folderId]!;
  StreamController<List<ActivityRecord>> get _controller =>
      _controllers[folderId]!;

  List<ActivityRecord> _sorted() =>
      [..._records]..sort((a, b) => b.timestamp.compareTo(a.timestamp));

  void _emit() => _controller.add(_sorted());

  @override
  Stream<List<ActivityRecord>> streamRecords() {
    // broadcast stream은 새 구독자에게 과거 이벤트를 다시 보내주지 않으므로,
    // Stream.multi로 구독 시점의 현재 상태를 동기적으로 먼저 내보낸 뒤 이후 갱신을 이어붙인다.
    return Stream.multi((controller) {
      controller.add(_sorted());
      final subscription = _controller.stream.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  @override
  Future<void> addRecord(ActivityRecord record) async {
    final id = record.id.isEmpty
        ? 'local-${DateTime.now().microsecondsSinceEpoch}'
        : record.id;
    _records.add(record.copyWith(id: id));
    _emit();
  }

  @override
  Future<void> updateRecord(ActivityRecord record) async {
    final index = _records.indexWhere((r) => r.id == record.id);
    if (index == -1) {
      _records.add(record);
    } else {
      _records[index] = record;
    }
    _emit();
  }

  @override
  Future<void> deleteRecord(String recordId) async {
    _records.removeWhere((r) => r.id == recordId);
    _emit();
  }
}
