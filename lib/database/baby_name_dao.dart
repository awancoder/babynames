import 'package:floor/floor.dart';
import 'baby_name_entity.dart';

@dao
abstract class BabyNameDao {
  @Query('SELECT * FROM baby_names ORDER BY name ASC')
  Future<List<BabyNameEntity>> getAllBabyNames();

  @Query('SELECT * FROM baby_names WHERE id = :id')
  Future<BabyNameEntity?> getBabyNameById(String id);

  @Query('SELECT * FROM baby_names WHERE gender = :gender ORDER BY name ASC')
  Future<List<BabyNameEntity>> getBabyNamesByGender(String gender);

  @insert
  Future<void> insertBabyName(BabyNameEntity babyName);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertBabyNames(List<BabyNameEntity> babyNames);

  @update
  Future<void> updateBabyName(BabyNameEntity babyName);

  @delete
  Future<void> deleteBabyName(BabyNameEntity babyName);

  @Query('DELETE FROM baby_names')
  Future<void> deleteAllBabyNames();

  @Query('SELECT COUNT(*) FROM baby_names')
  Future<int?> getCount();

  @Query('SELECT * FROM baby_names WHERE is_favorite = 1')
  Future<List<BabyNameEntity>> getFavoriteBabyNames();

  @Query('UPDATE baby_names SET is_favorite = :isFavorite WHERE id = :id')
  Future<void> setFavorite(String id, bool isFavorite);
}
