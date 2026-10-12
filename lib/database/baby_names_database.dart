import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'baby_name_entity.dart';
import 'baby_name_dao.dart';

part 'baby_names_database.g.dart';

@Database(version: 13, entities: [BabyNameEntity])
abstract class BabyNamesDatabase extends FloorDatabase {
  BabyNameDao get babyNameDao;
}

/// v10 -> v11: adds `is_favorite` so favorites survive app restarts
/// instead of living only in [FavoritesProvider]'s in-memory set.
final migration10to11 = Migration(10, 11, (database) async {
  await database.execute(
    'ALTER TABLE baby_names ADD COLUMN is_favorite INTEGER NOT NULL DEFAULT 0',
  );
});

/// v11 -> v12: satu baris per nama (+ gender) alih-alih satu per asal.
///
/// Id berubah dari angka berurut menjadi `nama|gender`, jadi baris lama tidak
/// bisa dipakai ulang. Tabel dikosongkan (di-seed ulang saat count == 0) dan
/// favorit disimpan sementara di `pending_favorites` untuk dipulihkan oleh
/// `DatabaseService` setelah seeding.
final migration11to12 = Migration(11, 12, (database) async {
  await database.execute(
    'CREATE TABLE IF NOT EXISTS pending_favorites (id TEXT PRIMARY KEY)',
  );
  await database.execute(
    "INSERT OR IGNORE INTO pending_favorites "
    "SELECT lower(trim(name)) || '|' || gender FROM baby_names "
    "WHERE is_favorite = 1",
  );
  await database.execute('DELETE FROM baby_names');
  await database.execute(
    'DROP INDEX IF EXISTS `index_baby_names_name_gender_origin`',
  );
  await database.execute(
    'CREATE UNIQUE INDEX IF NOT EXISTS `index_baby_names_name_gender` '
    'ON `baby_names` (`name`, `gender`)',
  );
});

/// v12 -> v13: arti nama berprefiks (mis. "Panca Budianto") kini menjelaskan
/// tiap kata dan versi Inggrisnya diterjemahkan. Data di-seed dari kode, jadi
/// cukup dikosongkan agar di-seed ulang; id sudah stabil (`nama|gender`),
/// favorit tinggal dipulihkan lewat `pending_favorites`.
final migration12to13 = Migration(12, 13, (database) async {
  await database.execute(
    'CREATE TABLE IF NOT EXISTS pending_favorites (id TEXT PRIMARY KEY)',
  );
  await database.execute(
    'INSERT OR IGNORE INTO pending_favorites '
    'SELECT id FROM baby_names WHERE is_favorite = 1',
  );
  await database.execute('DELETE FROM baby_names');
});

final babyNamesMigrations = [migration10to11, migration11to12, migration12to13];
