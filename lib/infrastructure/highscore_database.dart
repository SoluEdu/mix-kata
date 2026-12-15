import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'highscore_table.dart';

part 'highscore_database.g.dart';

QueryExecutor _openConnection() {
  return driftDatabase(
    name: 'Database',
    web: DriftWebOptions(
      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
      driftWorker: Uri.parse('drift_worker.js'),
    ),
  );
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
