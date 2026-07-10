import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import 'baby_name_entity.dart';
import 'baby_name_dao.dart';

part 'baby_names_database.g.dart';

@Database(version: 10, entities: [BabyNameEntity])
abstract class BabyNamesDatabase extends FloorDatabase {
  BabyNameDao get babyNameDao;
}
