import 'baby_names_database.dart';
import 'baby_name_entity.dart';
import '../models/baby_name.dart';
import 'database_service.dart';

class BabyNamesRepository {
  static final BabyNamesRepository _instance = BabyNamesRepository._internal();

  late BabyNamesDatabase _database;
  bool _initialized = false;
  List<BabyName>? _cachedNames;

  BabyNamesRepository._internal();

  factory BabyNamesRepository() {
    return _instance;
  }

  Future<void> initialize() async {
    if (_initialized) return;
    _database = await DatabaseService.getDatabase();
    _initialized = true;
  }

  Future<List<BabyName>> getAllBabyNames() async {
    // Use cache if available
    if (_cachedNames != null) {
      return _cachedNames!;
    }

    final entities = await _database.babyNameDao.getAllBabyNames();
    _cachedNames = entities.map(_entityToModel).toList();
    return _cachedNames!;
  }

  Future<List<BabyName>> getBabyNamesByGender(String gender) async {
    final entities = await _database.babyNameDao.getBabyNamesByGender(gender);
    return entities.map(_entityToModel).toList();
  }

  Future<BabyName?> getBabyNameById(String id) async {
    final entity = await _database.babyNameDao.getBabyNameById(id);
    return entity != null ? _entityToModel(entity) : null;
  }

  Future<Set<String>> getFavoriteIds() async {
    final entities = await _database.babyNameDao.getFavoriteBabyNames();
    return entities.map((e) => e.id).toSet();
  }

  Future<void> setFavorite(String id, bool isFavorite) {
    return _database.babyNameDao.setFavorite(id, isFavorite);
  }

  BabyName _entityToModel(BabyNameEntity entity) {
    return BabyName(
      id: entity.id,
      name: entity.name,
      meaning: entity.meaning,
      meaning_en: entity.meaning_en,
      origin: entity.origin,
      origin_en: entity.origin_en,
      gender: entity.gender,
    );
  }
}
