import 'dart:convert';
import 'dart:math';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../../activity_types/activity_type.dart';

/// 앱 전체에서 공유하는 기기 로컬 SQLite DB.
///
/// Repository 구현체들은 이 인스턴스를 통해서만 폴더/기록 테이블을 읽고 쓴다 —
/// 나중에 서버 백엔드로 옮길 때도 [FolderRepository]/[ActivityRecordRepository]
/// 인터페이스만 유지한 채 이 파일 대신 원격 구현체로 갈아끼우면 되고, 화면 쪽
/// 코드는 전혀 바뀌지 않는다.
class AppDatabase {
  AppDatabase._();

  static Database? _database;
  static Future<Database>? _opening;

  static Future<Database> instance() {
    final database = _database;
    if (database != null) return Future.value(database);
    return _opening ??= _open();
  }

  static Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'routinelog.db');
    final db = await openDatabase(
      path,
      version: 4,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE folders (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            activity_type_id TEXT NOT NULL,
            created_at INTEGER NOT NULL,
            custom_field_schema TEXT,
            result_label TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE activity_records (
            id TEXT PRIMARY KEY,
            folder_id TEXT NOT NULL,
            activity_type_id TEXT NOT NULL,
            timestamp INTEGER NOT NULL,
            fields TEXT NOT NULL,
            note TEXT
          )
        ''');
        await db.execute(
          'CREATE INDEX idx_activity_records_folder_id ON activity_records(folder_id)',
        );
        await _seedExampleFolders(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // v2: "나만의 공식" 활동 유형(사용자 정의 스키마) + 기록 메모 지원을 위해 컬럼 추가.
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE folders ADD COLUMN custom_field_schema TEXT',
          );
          await db.execute('ALTER TABLE folders ADD COLUMN result_label TEXT');
          await db.execute('ALTER TABLE activity_records ADD COLUMN note TEXT');
        }
        // v3: 이미 설치돼 있던 기기(onCreate가 다시 안 불림)에도 예시 폴더를 넣어준다.
        if (oldVersion < 3) {
          await _seedExampleFolders(db);
        }
        // v4: 예시 폴더 구성을 "나만의 공식 3개"에서 "활동 유형별로 하나씩"으로 변경.
        if (oldVersion < 4) {
          await db.delete(
            'folders',
            where: 'id IN (?, ?)',
            whereArgs: ['example-coffee', 'example-focus'],
          );
          await _seedExampleFolders(db);
        }
      },
    );
    if (_debugResetTestDataOnLaunch) {
      await _debugSeedTestData(db);
    }
    _database = db;
    return db;
  }

  /// 처음 앱을 설치했을 때 활동 유형별로 어떻게 쓰면 되는지 감이 안 올 수 있어서,
  /// 활동 유형 하나당 예시 폴더를 하나씩 만들어둔다 — 기록은 비어있고 폴더/조건
  /// 구조만 있으니 사용자가 직접 실제 기록을 쌓아나가면 된다. 지하철/카페 웨이팅은
  /// 스키마가 코드에 고정돼 있어 폴더만 만들면 되고, "나만의 공식"만 조건 스키마를
  /// 직접 채워줘야 한다. `activity_type_id` 문자열은 각 [ActivityType.id]
  /// (`SubwayActivityType`='subway', `CafeWaitingActivityType`='cafeWaiting',
  /// `ResearchActivityType`='research')와 반드시 일치해야 한다(순환 참조를 피하려고
  /// 문자열로 직접 넣었다).
  static Future<void> _seedExampleFolders(Database db) async {
    final now = DateTime.now().millisecondsSinceEpoch;

    Future<void> insertFolder({
      required String id,
      required String name,
      required String activityTypeId,
      String? resultLabel,
      List<ActivityFieldSchema>? conditions,
    }) async {
      await db.insert('folders', {
        'id': id,
        'name': name,
        'activity_type_id': activityTypeId,
        'created_at': now,
        'custom_field_schema': conditions == null
            ? null
            : jsonEncode(conditions.map((f) => f.toJson()).toList()),
        'result_label': resultLabel,
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    await insertFolder(
      id: 'example-commute',
      name: '퇴근',
      activityTypeId: 'subway',
    );

    await insertFolder(
      id: 'example-bakery',
      name: '빵집 대기',
      activityTypeId: 'cafeWaiting',
    );

    await insertFolder(
      id: 'example-cooking',
      name: '요리',
      activityTypeId: 'research',
      resultLabel: '면 꼬들함 · 간 맞추기',
      conditions: const [
        ActivityFieldSchema(
          key: 'waterMl',
          label: '물 양(ml)',
          type: FieldType.integer,
          min: 0,
        ),
        ActivityFieldSchema(
          key: 'heatLevel',
          label: '불 세기',
          type: FieldType.singleSelect,
          allowCustomValue: true,
          options: [
            FieldOption('low', '약불'),
            FieldOption('medium', '중불'),
            FieldOption('high', '강불'),
          ],
        ),
        ActivityFieldSchema(
          key: 'timerMinutes',
          label: '타이머 시간(분)',
          type: FieldType.integer,
          min: 0,
        ),
      ],
    );
  }

  // ================= 테스트용 데이터 (임시) =================
  //
  // 지금 여러 화면을 한꺼번에 테스트해야 해서, 앱을 켤 때마다 기존 폴더/기록을
  // 전부 지우고 활동 유형별로 여러 폴더 + 넉넉한 기록을 다시 채워 넣는다.
  // 테스트가 끝나면 [_debugResetTestDataOnLaunch]를 false로 바꾸면 된다 —
  // 그러면 [_seedExampleFolders]가 만드는 온보딩용 예시 3개만 남는 원래
  // 동작으로 돌아간다. (이 블록 자체를 지워도 무방하다.)
  static const _debugResetTestDataOnLaunch = true;

  static Future<void> _debugSeedTestData(Database db) async {
    await db.delete('activity_records');
    await db.delete('folders');

    final random = Random(20260710);
    final now = DateTime.now();

    T pick<T>(List<T> options) => options[random.nextInt(options.length)];

    // "베스트"/"어디서 앉을까"는 같은 조건 조합이 최소 표본 수 이상 쌓여야 뜬다.
    // 칸/문/시간대 같은 차원을 매 기록마다 완전히 독립적으로 무작위화하면 조합의
    // 가짓수가 기록 수보다 많아져서 거의 모든 조합이 표본 1개짜리로 쪼개지고,
    // 결국 "베스트"가 텅 비어 보인다. 실제 사용자도 대부분 같은 칸/문/시간대를
    // 반복하고 가끔만 다르게 하므로, 아래 각 폴더 생성 루프에서 `isUsual` 확률로
    // "평소 패턴" 값을 쓰고 나머지만 무작위로 흩어서 현실적인 반복 패턴을 만든다.

    Future<void> insertFolder({
      required String id,
      required String name,
      required String activityTypeId,
      String? resultLabel,
      List<ActivityFieldSchema>? conditions,
      int daysAgoCreated = 90,
    }) {
      return db.insert('folders', {
        'id': id,
        'name': name,
        'activity_type_id': activityTypeId,
        'created_at': now
            .subtract(Duration(days: daysAgoCreated))
            .millisecondsSinceEpoch,
        'custom_field_schema': conditions == null
            ? null
            : jsonEncode(conditions.map((f) => f.toJson()).toList()),
        'result_label': resultLabel,
      });
    }

    var recordSeq = 0;
    Future<void> insertRecord({
      required String folderId,
      required String activityTypeId,
      required DateTime timestamp,
      required Map<String, dynamic> fields,
      String? note,
    }) {
      recordSeq++;
      return db.insert('activity_records', {
        'id': 'test-record-$recordSeq',
        'folder_id': folderId,
        'activity_type_id': activityTypeId,
        'timestamp': timestamp.millisecondsSinceEpoch,
        'fields': jsonEncode(fields),
        'note': note,
      });
    }

    // ---------- 지하철: 퇴근 ----------
    const homeCommuteId = 'test-commute-home';
    await insertFolder(id: homeCommuteId, name: '퇴근', activityTypeId: 'subway');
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
    for (var daysAgo = 90; daysAgo >= 1; daysAgo--) {
      final date = now.subtract(Duration(days: daysAgo));
      if (date.weekday == DateTime.sunday) continue;
      if (date.weekday == DateTime.saturday && random.nextDouble() >= 0.3) {
        continue;
      }
      // 평소엔 3-2를 타고 18:34~39에 몰려서 출발한다 — 이 조합일 때 착석 확률도 높다.
      final isUsual = random.nextDouble() < 0.6;
      final carNumber = isUsual ? 3 : pick([1, 2, 4, 5, 6]);
      final doorNumber = isUsual ? 2 : pick([1, 3, 4]);
      final minute = isUsual ? 34 + random.nextInt(6) : random.nextInt(60);
      final seated = random.nextDouble() < (isUsual ? 0.8 : 0.35);
      await insertRecord(
        folderId: homeCommuteId,
        activityTypeId: 'subway',
        timestamp: DateTime(date.year, date.month, date.day, 18, minute),
        fields: {
          'line': '수인분당선',
          'direction': '인천행',
          'carNumber': carNumber,
          'doorNumber': doorNumber,
          'boardingStation': '선릉역',
          'seated': seated,
          if (seated) 'seatedStation': pick(seatedStationPool),
        },
      );
    }

    // ---------- 지하철: 출근 ----------
    const workCommuteId = 'test-commute-work';
    await insertFolder(id: workCommuteId, name: '출근', activityTypeId: 'subway');
    for (var daysAgo = 60; daysAgo >= 1; daysAgo--) {
      final date = now.subtract(Duration(days: daysAgo));
      if (date.weekday == DateTime.saturday ||
          date.weekday == DateTime.sunday) {
        continue;
      }
      // 평소엔 7-1에 8:03~07 사이 탄다 — 출근길은 붐벼서 그 조합이어도 착석 확률이 낮다.
      final isUsual = random.nextDouble() < 0.6;
      final carNumber = isUsual ? 7 : pick([1, 2, 3, 4, 5, 6, 8, 9, 10]);
      final doorNumber = isUsual ? 1 : pick([2, 3, 4]);
      final minute = isUsual ? 3 + random.nextInt(5) : random.nextInt(30);
      final seated = random.nextDouble() < (isUsual ? 0.5 : 0.15);
      await insertRecord(
        folderId: workCommuteId,
        activityTypeId: 'subway',
        timestamp: DateTime(date.year, date.month, date.day, 8, minute),
        fields: {
          'line': '2호선',
          'direction': '내선순환',
          'carNumber': carNumber,
          'doorNumber': doorNumber,
          'boardingStation': '강남역',
          'seated': seated,
          if (seated) 'seatedStation': pick(['역삼역', '선릉역', '삼성역', '종합운동장역']),
        },
      );
    }

    // ---------- 웨이팅: 빵집 대기 ----------
    const bakeryId = 'test-bakery';
    await insertFolder(
      id: bakeryId,
      name: '빵집 대기',
      activityTypeId: 'cafeWaiting',
    );
    for (var daysAgo = 60; daysAgo >= 1; daysAgo -= pick([1, 2])) {
      final date = now.subtract(Duration(days: daysAgo));
      // "베스트"는 요일도 조합 조건이라, 표본이 쌓이려면 어느 한 요일+시간대+날씨
      // 조합이 자주 반복돼야 한다 — 화요일 10시·맑음일 때 한산해서 잘 들어간다는
      // 패턴을 심어둔다.
      final isUsualSlot =
          date.weekday == DateTime.tuesday && random.nextDouble() < 0.75;
      final hour = isUsualSlot ? 10 : pick([10, 11, 14, 17, 19]);
      final minute = isUsualSlot ? 0 : pick([0, 15, 30, 45]);
      final weather = isUsualSlot
          ? 'sunny'
          : pick(['sunny', 'sunny', 'cloudy', 'rainy']);
      final estimated = pick([0, 10, 20, 30]);
      final busy =
          date.weekday == DateTime.saturday ||
          date.weekday == DateTime.sunday ||
          hour == 11;
      final entered =
          random.nextDouble() < (isUsualSlot ? 0.85 : (busy ? 0.4 : 0.7));
      await insertRecord(
        folderId: bakeryId,
        activityTypeId: 'cafeWaiting',
        timestamp: DateTime(date.year, date.month, date.day, hour, minute),
        fields: {
          'weather': weather,
          'estimatedWaitMinutes': estimated,
          'entered': entered,
          if (entered)
            'waitMinutes': (estimated + random.nextInt(11) - 5).clamp(0, 999),
        },
      );
    }

    // ---------- 웨이팅: 카페 웨이팅 ----------
    const cafeId = 'test-cafe';
    await insertFolder(
      id: cafeId,
      name: '카페 웨이팅',
      activityTypeId: 'cafeWaiting',
    );
    for (var daysAgo = 40; daysAgo >= 1; daysAgo -= pick([1, 2, 3])) {
      final date = now.subtract(Duration(days: daysAgo));
      // 금요일 아침 9시·맑음엔 한산하다는 패턴을 심어둔다.
      final isUsualSlot =
          date.weekday == DateTime.friday && random.nextDouble() < 0.75;
      final hour = isUsualSlot ? 9 : pick([9, 13, 15, 20]);
      final minute = isUsualSlot ? 0 : pick([0, 20, 40]);
      final weather = isUsualSlot ? 'sunny' : pick(['sunny', 'rainy']);
      final estimated = pick([0, 10, 20]);
      final entered = random.nextDouble() < (isUsualSlot ? 0.85 : 0.6);
      await insertRecord(
        folderId: cafeId,
        activityTypeId: 'cafeWaiting',
        timestamp: DateTime(date.year, date.month, date.day, hour, minute),
        fields: {
          'weather': weather,
          'estimatedWaitMinutes': estimated,
          'entered': entered,
          if (entered)
            'waitMinutes': (estimated + random.nextInt(7) - 3).clamp(0, 999),
        },
      );
    }

    // ---------- 나만의 공식: 요리 ----------
    const cookingId = 'test-cooking';
    await insertFolder(
      id: cookingId,
      name: '요리',
      activityTypeId: 'research',
      resultLabel: '면 꼬들함 · 간 맞추기',
      conditions: const [
        ActivityFieldSchema(
          key: 'waterMl',
          label: '물 양(ml)',
          type: FieldType.integer,
          min: 0,
        ),
        ActivityFieldSchema(
          key: 'heatLevel',
          label: '불 세기',
          type: FieldType.singleSelect,
          allowCustomValue: true,
          options: [
            FieldOption('low', '약불'),
            FieldOption('medium', '중불'),
            FieldOption('high', '강불'),
          ],
        ),
        ActivityFieldSchema(
          key: 'timerMinutes',
          label: '타이머 시간(분)',
          type: FieldType.integer,
          min: 0,
        ),
      ],
    );
    for (var daysAgo = 30; daysAgo >= 1; daysAgo -= pick([1, 2])) {
      final date = now.subtract(Duration(days: daysAgo));
      // 물 500ml·중불·타이머 10분·저녁 7시가 평소 레시피고, 이 조합일 때 성공률도 높다.
      final isUsual = random.nextDouble() < 0.55;
      final water = isUsual ? 500 : pick([400, 450, 550]);
      final heat = isUsual ? 'medium' : pick(['low', 'high']);
      final timer = isUsual ? 10 : pick([8, 9, 11, 12]);
      final hour = isUsual ? 19 : pick([12, 20]);
      final success = isUsual
          ? random.nextDouble() < 0.9
          : random.nextDouble() < 0.3;
      await insertRecord(
        folderId: cookingId,
        activityTypeId: 'research',
        timestamp: DateTime(date.year, date.month, date.day, hour),
        fields: {
          'waterMl': water,
          'heatLevel': heat,
          'timerMinutes': timer,
          'success': success,
        },
        note: success ? null : pick([null, null, '다음엔 물을 좀 줄여보자', '면이 좀 불었다']),
      );
    }

    // ---------- 나만의 공식: 커피 ----------
    const coffeeId = 'test-coffee';
    await insertFolder(
      id: coffeeId,
      name: '커피',
      activityTypeId: 'research',
      resultLabel: '황금 추출',
      conditions: const [
        ActivityFieldSchema(
          key: 'grindClicks',
          label: '분쇄도(click)',
          type: FieldType.integer,
          min: 0,
        ),
        ActivityFieldSchema(
          key: 'doseGrams',
          label: '원두 량(g)',
          type: FieldType.integer,
          min: 0,
        ),
        ActivityFieldSchema(
          key: 'tampingStrength',
          label: '탬핑 강도',
          type: FieldType.singleSelect,
          allowCustomValue: true,
          options: [
            FieldOption('light', '약'),
            FieldOption('medium', '중'),
            FieldOption('strong', '강'),
          ],
        ),
      ],
    );
    for (var daysAgo = 45; daysAgo >= 1; daysAgo -= pick([1, 2])) {
      final date = now.subtract(Duration(days: daysAgo));
      // 분쇄도 20click·원두 18g·중강도 탬핑·아침 8시가 평소 세팅이고, 이 조합일 때
      // 성공률(황금 추출)도 높다.
      final isUsual = random.nextDouble() < 0.55;
      final clicks = isUsual ? 20 : pick([18, 22, 24]);
      final dose = isUsual ? 18 : pick([17, 19]);
      final tamp = isUsual ? 'medium' : pick(['light', 'strong']);
      final hour = isUsual ? 8 : pick([7, 9]);
      final success = isUsual
          ? random.nextDouble() < 0.85
          : random.nextDouble() < 0.3;
      await insertRecord(
        folderId: coffeeId,
        activityTypeId: 'research',
        timestamp: DateTime(date.year, date.month, date.day, hour),
        fields: {
          'grindClicks': clicks,
          'doseGrams': dose,
          'tampingStrength': tamp,
          'success': success,
        },
      );
    }
  }
}
