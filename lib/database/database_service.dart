import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:path/path.dart' as path_pkg;
import 'baby_names_database.dart';
import 'baby_names_seeder.dart';

class DatabaseService {
  static BabyNamesDatabase? _database;
  static bool _isSeeding = false;
  static bool _seeded = false;

  static Future<BabyNamesDatabase> getDatabase() async {
    if (_database != null) {
      if (!_seeded && !_isSeeding) {
        await _checkAndSeed();
      }
      return _database!;
    }

    try {
      _database = await $FloorBabyNamesDatabase.databaseBuilder('baby_names.db').build();
    } catch (e) {
      // Migration failure — delete stale database and recreate from scratch.
      // Safe because all data is seeded from code, nothing is user-generated.
      print('DB build failed (migration?): $e — recreating');
      final dbDir = await sqflite.getDatabasesPath();
      final dbPath = path_pkg.join(dbDir, 'baby_names.db');
      await sqflite.deleteDatabase(dbPath);
      _database = await $FloorBabyNamesDatabase.databaseBuilder('baby_names.db').build();
    }

    await _checkAndSeed();
    return _database!;
  }

  static Future<void> _checkAndSeed() async {
    if (_isSeeding || _seeded) return;
    _isSeeding = true;
    try {
      final count = await _database!.babyNameDao.getCount();
      print('DB count before: $count');
      if (count == null || count == 0) {
        await _seedDatabase();
        final after = await _database!.babyNameDao.getCount();
        print('DB count after: $after');
      }
      _seeded = true;
    } catch (e) {
      print('DB seed error: $e');
    } finally {
      _isSeeding = false;
    }
  }

  static Future<void> _seedDatabase() async {
    final seedData = await BabyNamesSeeder.getSeedData();
    print('Seeder: ${seedData.length} entries to insert');
    const int batchSize = 1000;
    int inserted = 0;
    for (int i = 0; i < seedData.length; i += batchSize) {
      final end = (i + batchSize < seedData.length) ? i + batchSize : seedData.length;
      try {
        await _database!.babyNameDao.insertBabyNames(seedData.sublist(i, end));
        inserted += end - i;
      } catch (e) {
        print('Batch insert error at $i: $e');
      }
    }
    print('Seeder done: $inserted inserted');
  }

  static Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
    }
  }
}
