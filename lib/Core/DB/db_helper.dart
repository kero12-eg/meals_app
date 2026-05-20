import 'package:meals_app/Core/DB/task_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static final DbHelper instance = DbHelper();
  Database? _db;

  Future<Database?>? getinstance() async {
    _db ??= await _initDB(dbName: 'tasks.db');
    return _db;
  }

  Future<Database> _initDB({required String dbName}) async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, dbName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => _onDBCreate(db),
    );
  }

  static Future<void> _onDBCreate(Database db) async {
    String sqlquery = '''
    CREATE TABLE tasks(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    rate INTEGER,
    time TEXT,
    description TEXT,
    imageurl TEXT
    )
    ''';
    await db.execute(sqlquery);
  }

  Future<dynamic> deletTask(int id) async {
    final db = await getinstance();
    return db!.delete('tasks', where: 'id=?', whereArgs: [id]);
  }

  Future<void> Insertmeal(TaskModel task) async {
    final db = await getinstance();
    await db!.insert('tasks', task.toMap());
  }

  Future<dynamic> updateTask(int id) async {
    final db = await getinstance();
   return db!.update('tasks', {}, where: 'id=?', whereArgs: [id]);
  }
  Future<dynamic> deleteall() async{
    final db = await getinstance();
   return db!.delete('tasks');
  } 
  Future<List<TaskModel>> getTask() async {
    final db = await getinstance();
    final List<Map<String, dynamic>> maps = await db!.query('tasks');
    return List.generate(
      maps.length,
      (indes) => TaskModel.fromMap(maps[indes]),
    );
  }
  Future<void> closeDb() async{
    final db = await getinstance();
    db!.close();
  }
}
