import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'highscore_table.dart';

part 'highscore_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'Database.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [HighScores])
class MixKataHighScoreDatabase extends _$MixKataHighScoreDatabase {
  MixKataHighScoreDatabase._internal() : super(_openConnection());

  static final MixKataHighScoreDatabase _instance =
      MixKataHighScoreDatabase._internal();

  factory MixKataHighScoreDatabase() => _instance;

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {},
      );

  Future<int> insertScore(int heart, int score, String difficulty) {
    return into(highScores).insert(HighScoresCompanion(
      heart: Value(heart),
      score: Value(score),
      difficulty: Value(difficulty),
    ));
  }

  Future<List<HighScore>> getAllScores(String difficulty) {
    return (select(highScores)
          ..where((tbl) => tbl.difficulty.equals(difficulty))
          ..orderBy([
            (t) => OrderingTerm.desc(t.score),
            (t) => OrderingTerm.desc(t.heart),
          ]))
        .get();
  }
}
