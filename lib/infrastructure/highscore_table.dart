import 'package:drift/drift.dart';

@DataClassName('HighScore')
class HighScores extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get score => integer()();
  IntColumn get heart => integer()();
  TextColumn get difficulty => text()();
}
