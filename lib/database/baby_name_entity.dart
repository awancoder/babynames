import 'package:floor/floor.dart';

@Entity(
  tableName: 'baby_names',
  indices: [
    Index(value: ['name', 'gender'], unique: true),
  ],
)
class BabyNameEntity {
  @primaryKey
  final String id;

  final String name;

  final String meaning;

  @ColumnInfo(name: 'meaning_en')
  final String meaning_en;

  final String origin;

  @ColumnInfo(name: 'origin_en')
  final String origin_en;

  final String gender; // 'male', 'female', 'neutral'

  @ColumnInfo(name: 'is_favorite')
  final bool isFavorite;

  BabyNameEntity({
    required this.id,
    required this.name,
    required this.meaning,
    required this.meaning_en,
    required this.origin,
    required this.origin_en,
    required this.gender,
    this.isFavorite = false,
  });
}
