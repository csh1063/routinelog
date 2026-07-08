import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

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
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE folders (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            activity_type_id TEXT NOT NULL,
            created_at INTEGER NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE activity_records (
            id TEXT PRIMARY KEY,
            folder_id TEXT NOT NULL,
            activity_type_id TEXT NOT NULL,
            timestamp INTEGER NOT NULL,
            fields TEXT NOT NULL
          )
        ''');
        await db.execute(
          'CREATE INDEX idx_activity_records_folder_id ON activity_records(folder_id)',
        );
      },
    );
    _database = db;
    return db;
  }
}
