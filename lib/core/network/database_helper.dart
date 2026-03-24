import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('circleup.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Increment version if schema changes
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const boolType = 'BOOLEAN NOT NULL';
    const integerType = 'INTEGER NOT NULL';
    const nullableText = 'TEXT';

    await db.execute('''
CREATE TABLE goals (
  id $idType,
  userId $textType,
  title $textType,
  originalInput $textType,
  status $textType,
  totalWeeks $integerType,
  createdAt $textType,
  completedAt $nullableText
)
''');

    await db.execute('''
CREATE TABLE milestones (
  id $idType,
  goalId $textType,
  weekNumber $integerType,
  title $textType,
  description $textType,
  successCriteria $textType,
  isCompleted $boolType,
  weekStartDate $nullableText,
  FOREIGN KEY (goalId) REFERENCES goals (id) ON DELETE CASCADE
)
''');

    await db.execute('''
CREATE TABLE checkins (
  id $idType,
  userId $textType,
  goalId $textType,
  status $textType,
  note $nullableText,
  date $textType,
  usedGraceDay $boolType,
  FOREIGN KEY (goalId) REFERENCES goals (id) ON DELETE CASCADE
)
''');

    // Caching for AI Reflections
    await db.execute('''
CREATE TABLE reflections (
  id $idType,
  userId $textType,
  content $textType,
  bestDayOfWeek $textType,
  totalCheckIns $integerType,
  doneCount $integerType,
  skipCount $integerType,
  weekOf $textType,
  generatedAt $textType
)
''');
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
