// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baby_names_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $BabyNamesDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $BabyNamesDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $BabyNamesDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<BabyNamesDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorBabyNamesDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $BabyNamesDatabaseBuilderContract databaseBuilder(String name) =>
      _$BabyNamesDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $BabyNamesDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$BabyNamesDatabaseBuilder(null);
}

class _$BabyNamesDatabaseBuilder implements $BabyNamesDatabaseBuilderContract {
  _$BabyNamesDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $BabyNamesDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $BabyNamesDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<BabyNamesDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$BabyNamesDatabase();
    database.database = await database.open(path, _migrations, _callback);
    return database;
  }
}

class _$BabyNamesDatabase extends BabyNamesDatabase {
  _$BabyNamesDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  BabyNameDao? _babyNameDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 13,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
          database,
          startVersion,
          endVersion,
          migrations,
        );

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
          'CREATE TABLE IF NOT EXISTS `baby_names` (`id` TEXT NOT NULL, `name` TEXT NOT NULL, `meaning` TEXT NOT NULL, `meaning_en` TEXT NOT NULL, `origin` TEXT NOT NULL, `origin_en` TEXT NOT NULL, `gender` TEXT NOT NULL, `is_favorite` INTEGER NOT NULL, PRIMARY KEY (`id`))',
        );
        await database.execute(
          'CREATE UNIQUE INDEX `index_baby_names_name_gender` ON `baby_names` (`name`, `gender`)',
        );

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  BabyNameDao get babyNameDao {
    return _babyNameDaoInstance ??= _$BabyNameDao(database, changeListener);
  }
}

class _$BabyNameDao extends BabyNameDao {
  _$BabyNameDao(this.database, this.changeListener)
    : _queryAdapter = QueryAdapter(database),
      _babyNameEntityInsertionAdapter = InsertionAdapter(
        database,
        'baby_names',
        (BabyNameEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'meaning': item.meaning,
          'meaning_en': item.meaning_en,
          'origin': item.origin,
          'origin_en': item.origin_en,
          'gender': item.gender,
          'is_favorite': item.isFavorite ? 1 : 0,
        },
      ),
      _babyNameEntityUpdateAdapter = UpdateAdapter(
        database,
        'baby_names',
        ['id'],
        (BabyNameEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'meaning': item.meaning,
          'meaning_en': item.meaning_en,
          'origin': item.origin,
          'origin_en': item.origin_en,
          'gender': item.gender,
          'is_favorite': item.isFavorite ? 1 : 0,
        },
      ),
      _babyNameEntityDeletionAdapter = DeletionAdapter(
        database,
        'baby_names',
        ['id'],
        (BabyNameEntity item) => <String, Object?>{
          'id': item.id,
          'name': item.name,
          'meaning': item.meaning,
          'meaning_en': item.meaning_en,
          'origin': item.origin,
          'origin_en': item.origin_en,
          'gender': item.gender,
          'is_favorite': item.isFavorite ? 1 : 0,
        },
      );

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<BabyNameEntity> _babyNameEntityInsertionAdapter;

  final UpdateAdapter<BabyNameEntity> _babyNameEntityUpdateAdapter;

  final DeletionAdapter<BabyNameEntity> _babyNameEntityDeletionAdapter;

  @override
  Future<List<BabyNameEntity>> getAllBabyNames() async {
    return _queryAdapter.queryList(
      'SELECT * FROM baby_names ORDER BY name ASC',
      mapper: (Map<String, Object?> row) => BabyNameEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        meaning: row['meaning'] as String,
        meaning_en: row['meaning_en'] as String,
        origin: row['origin'] as String,
        origin_en: row['origin_en'] as String,
        gender: row['gender'] as String,
        isFavorite: (row['is_favorite'] as int) != 0,
      ),
    );
  }

  @override
  Future<BabyNameEntity?> getBabyNameById(String id) async {
    return _queryAdapter.query(
      'SELECT * FROM baby_names WHERE id = ?1',
      mapper: (Map<String, Object?> row) => BabyNameEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        meaning: row['meaning'] as String,
        meaning_en: row['meaning_en'] as String,
        origin: row['origin'] as String,
        origin_en: row['origin_en'] as String,
        gender: row['gender'] as String,
        isFavorite: (row['is_favorite'] as int) != 0,
      ),
      arguments: [id],
    );
  }

  @override
  Future<List<BabyNameEntity>> getBabyNamesByGender(String gender) async {
    return _queryAdapter.queryList(
      'SELECT * FROM baby_names WHERE gender = ?1 ORDER BY name ASC',
      mapper: (Map<String, Object?> row) => BabyNameEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        meaning: row['meaning'] as String,
        meaning_en: row['meaning_en'] as String,
        origin: row['origin'] as String,
        origin_en: row['origin_en'] as String,
        gender: row['gender'] as String,
        isFavorite: (row['is_favorite'] as int) != 0,
      ),
      arguments: [gender],
    );
  }

  @override
  Future<void> deleteAllBabyNames() async {
    await _queryAdapter.queryNoReturn('DELETE FROM baby_names');
  }

  @override
  Future<int?> getCount() async {
    return _queryAdapter.query(
      'SELECT COUNT(*) FROM baby_names',
      mapper: (Map<String, Object?> row) => row.values.first as int,
    );
  }

  @override
  Future<List<BabyNameEntity>> getFavoriteBabyNames() async {
    return _queryAdapter.queryList(
      'SELECT * FROM baby_names WHERE is_favorite = 1',
      mapper: (Map<String, Object?> row) => BabyNameEntity(
        id: row['id'] as String,
        name: row['name'] as String,
        meaning: row['meaning'] as String,
        meaning_en: row['meaning_en'] as String,
        origin: row['origin'] as String,
        origin_en: row['origin_en'] as String,
        gender: row['gender'] as String,
        isFavorite: (row['is_favorite'] as int) != 0,
      ),
    );
  }

  @override
  Future<void> setFavorite(String id, bool isFavorite) async {
    await _queryAdapter.queryNoReturn(
      'UPDATE baby_names SET is_favorite = ?2 WHERE id = ?1',
      arguments: [id, isFavorite ? 1 : 0],
    );
  }

  @override
  Future<void> insertBabyName(BabyNameEntity babyName) async {
    await _babyNameEntityInsertionAdapter.insert(
      babyName,
      OnConflictStrategy.abort,
    );
  }

  @override
  Future<void> insertBabyNames(List<BabyNameEntity> babyNames) async {
    await _babyNameEntityInsertionAdapter.insertList(
      babyNames,
      OnConflictStrategy.ignore,
    );
  }

  @override
  Future<void> updateBabyName(BabyNameEntity babyName) async {
    await _babyNameEntityUpdateAdapter.update(
      babyName,
      OnConflictStrategy.abort,
    );
  }

  @override
  Future<void> deleteBabyName(BabyNameEntity babyName) async {
    await _babyNameEntityDeletionAdapter.delete(babyName);
  }
}
